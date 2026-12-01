`timescale 1ns/1ps

module gpio_soc_tb;

    reg RESET = 1'b1;
    reg RXD = 1'b1;

    wire [4:0] LEDS;
    wire TXD;

    SOC dut (
        .RESET(RESET),
        .LEDS(LEDS),
        .RXD(RXD),
        .TXD(TXD)
    );

    initial begin
        $dumpfile("gpio_task3_compact.vcd");
        $dumpvars(0, dut.clk, RESET, LEDS, dut.GPIO_IP.gpio_addr, dut.GPIO_IP.gpio_write, dut.GPIO_IP.gpio_wdata, dut.GPIO_IP.gpio_rdata, dut.GPIO_IP.gpio_data_reg, dut.GPIO_IP.gpio_dir_reg, dut.GPIO_IP.gpio_out);

        #100 RESET = 1'b0;

        // Wait for firmware execution
        #20000000;

        $display("--------------------------------");
        $display("TASK-3 SOC DEBUG");
        $display("PC             = %h", dut.CPU.PC);
        $display("GPIO DATA REG  = %h", dut.GPIO_IP.gpio_data_reg);
        $display("GPIO DIR REG   = %h", dut.GPIO_IP.gpio_dir_reg);
        $display("GPIO OUTPUT    = %h", dut.gpio_out);
        $display("LEDS           = %b", LEDS);
        $display("--------------------------------");

        $finish;
    end

endmodule
