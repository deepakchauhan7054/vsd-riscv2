`timescale 1ns/1ps

module gpio_task3_tb;

    reg clk = 0;
    reg gpio_write = 0;
    reg [2:0] gpio_addr = 0;
    reg [31:0] gpio_wdata = 0;
    reg [31:0] gpio_in = 0;

    wire [31:0] gpio_rdata;
    wire [31:0] gpio_out;

    GPIO dut (
        .clk(clk),
        .gpio_write(gpio_write),
        .gpio_addr(gpio_addr),
        .gpio_wdata(gpio_wdata),
        .gpio_in(gpio_in),
        .gpio_rdata(gpio_rdata),
        .gpio_out(gpio_out)
    );

    always #5 clk = ~clk;

    task write_reg;
        input [2:0] addr;
        input [31:0] data;
        begin
            @(negedge clk);
            gpio_addr = addr;
            gpio_wdata = data;
            gpio_write = 1;

            @(negedge clk);
            gpio_write = 0;
        end
    endtask

    initial begin

        // Test 1: GPIO_DATA
        write_reg(3'b000, 32'h12345678);

        if (gpio_rdata !== 32'h12345678)
            $display("DATA TEST FAILED");
        else
            $display("DATA TEST PASSED: %h", gpio_rdata);

        // Test 2: GPIO_DIR - all output
        write_reg(3'b001, 32'hFFFFFFFF);

        if (gpio_out !== 32'h12345678)
            $display("DIR OUTPUT TEST FAILED");
        else
            $display("DIR OUTPUT TEST PASSED: %h", gpio_out);

        // Test 3: GPIO_READ - all input
        gpio_in = 32'hA5A5A5A5;
        write_reg(3'b001, 32'h00000000);
        gpio_addr = 3'b010;
        #1;

        if (gpio_rdata !== 32'hA5A5A5A5)
            $display("INPUT READ TEST FAILED");
        else
            $display("INPUT READ TEST PASSED: %h", gpio_rdata);

        // Test 4: Mixed input/output
        write_reg(3'b001, 32'h0000000F);
        gpio_addr = 3'b010;
        #1;

        if (gpio_out !== 32'h00000008 ||
            gpio_rdata !== 32'hA5A5A5A8)
            $display("MIXED GPIO TEST FAILED");
        else
            $display("MIXED GPIO TEST PASSED: OUT=%h READ=%h",
                     gpio_out, gpio_rdata);

        $display("TASK-3 GPIO SIMULATION COMPLETED");
        $finish;
    end

endmodule
