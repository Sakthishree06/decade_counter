module decade_counter (
    input clk,
    input reset,
    output reg [3:0] count
);
always @(posedge clk or posedge reset) begin

    if (reset)
        count <=0000;

  else if (count ==1001 )
        count <=0000;

    else
        count <= count+1;
end
endmodule