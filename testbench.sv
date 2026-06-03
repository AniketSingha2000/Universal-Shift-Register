// Code your testbench here
// or browse Examples
module usr_tb;

reg clk;
reg rst;
reg s_in;
reg load;
reg shift;
reg [1:0] mode;
reg [3:0] p_in;

wire s_out;
wire [3:0] p_out;


// DUT Instantiation
usr dut(
    .clk(clk),
    .rst(rst),
    .s_in(s_in),
    .load(load),
    .shift(shift),
    .p_in(p_in),
    .mode(mode),
    .s_out(s_out),
    .p_out(p_out)
);


// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial begin

    // Initial values
    rst   = 1;
    s_in  = 0;
    load  = 0;
    shift = 0;
    mode  = 2'b00;
    p_in  = 4'b0000;

    #10 rst = 0;
    // 1. SISO TEST
    $display("----- SISO TEST -----");

    mode = 2'b00;
    shift = 1;

    // Input = 1011
    s_in = 1; #10;
    s_in = 0; #10;
    s_in = 1; #10;
    s_in = 1; #10;

    // Extra clocks to shift out data
    s_in = 0; #10;
    s_in = 0; #10;
    s_in = 0; #10;
    s_in = 0; #10;

    // 2. SIPO TEST
    $display("----- SIPO TEST -----");

    rst = 1; #10;
    rst = 0;

    mode = 2'b01;
    shift = 1;

    // Input = 1011
    s_in = 1; #10;
    s_in = 0; #10;
    s_in = 1; #10;
    s_in = 1; #10;

    shift = 0;
    #20;
    // 3. PISO TEST
    $display("----- PISO TEST -----");

    rst = 1; #10;
    rst = 0;

    mode = 2'b10;

    // Load parallel data
    load = 1;
    p_in = 4'b1011;
    #10;

    load = 0;
    shift = 1;
    #50;

    // 4. PIPO TEST
    $display("----- PIPO TEST -----");

    rst = 1; #10;
    rst = 0;

    mode = 2'b11;

    load = 1;
    p_in = 4'b1011;
    #10;

    load = 0;
    #20;


    $finish;

end


// Waveform generation
initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, usr_tb);
end


// Monitor outputs
initial begin
    $monitor(
        "Time=%0t | Mode=%b | s_in=%b | p_in=%b | s_out=%b | p_out=%b",
        $time, mode, s_in, p_in, s_out, p_out
    );
end

endmodule