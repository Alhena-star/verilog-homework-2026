`timescale 1ns/1ps
module DE1_SoC(CLOCK_500Hz,KEY,LEDR,HEX0);
    input CLOCK_500Hz;
    input [3:0] KEY;
    output [9:0] LEDR;
    output [6:0] HEX0;
    reg key_d=1'b1,press=1'b0,init=1'b1;
    wire [9:0] q; wire cout,rst,blink; wire [7:0] period;
    wire a,b,c,d,e,f,g;
    always @(posedge CLOCK_500Hz) begin key_d<=KEY[0]; press<=key_d&~KEY[0]; end
    initial #1 init=1'b0;
    assign rst=init|(q[2]&press);
    assign period=q[2]?8'd50:8'd100;
    cd4017 u_count(CLOCK_500Hz,rst,~press,cout,q);
    cd4511 u_disp(q[1],q[2],1'b0,1'b0,a,b,c,d,e,f,g);
    clk_gen u_clk(blink,8'd50,period);
    assign LEDR={9'b0,(q[1]|q[2])&blink};
    assign HEX0=~{g,f,e,d,c,b,a};
endmodule
