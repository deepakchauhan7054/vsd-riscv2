module GPIO (
    input         clk,
    input         gpio_write,
    input  [2:0]  gpio_addr,
    input  [31:0] gpio_wdata,
    input  [31:0] gpio_in,
    output [31:0] gpio_rdata,
    output [31:0] gpio_out
);

    // Register address offsets
    localparam GPIO_DATA = 3'b000;
    localparam GPIO_DIR  = 3'b001;
    localparam GPIO_READ = 3'b010;

    // Internal registers
    reg [31:0] gpio_data_reg = 32'b0;
    reg [31:0] gpio_dir_reg  = 32'b0;

    // Write operation
    always @(posedge clk) begin
        if (gpio_write) begin
            case (gpio_addr)
                GPIO_DATA: gpio_data_reg <= gpio_wdata;
                GPIO_DIR:  gpio_dir_reg  <= gpio_wdata;
                default: ;
            endcase
        end
    end

    // Output pins: only direction-configured output bits
    assign gpio_out = gpio_data_reg & gpio_dir_reg;

    // Readback: output pins return DATA; input pins return gpio_in
    wire [31:0] gpio_read_value =
        (gpio_data_reg & gpio_dir_reg) |
        (gpio_in & ~gpio_dir_reg);

    // Read register selection
    assign gpio_rdata =
        (gpio_addr == GPIO_DATA) ? gpio_data_reg :
        (gpio_addr == GPIO_DIR)  ? gpio_dir_reg  :
        (gpio_addr == GPIO_READ) ? gpio_read_value :
                                   32'b0;

endmodule
