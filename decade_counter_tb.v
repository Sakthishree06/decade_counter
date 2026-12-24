module decade_counter_tb;
reg clk, reset;
wire [3:0] count;

decade_counter dut(clk, reset, count);

initial begin
    clk = 0;
    reset = 1;
    #10 reset = 0;
    #100 $finish;
end

always #5 clk = ~clk;

initial
  $monitor("Count = %b", count);
endmodule