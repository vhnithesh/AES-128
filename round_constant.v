module round_constant (
    clk,
    o_Output,
    o_Output_2,
    o_Output_3,
    o_Output_4,
    o_Output_5,
    o_Output_6,
    o_Output_7,
    o_Output_8,
    o_Output_9,
    o_Output_10
    );


    input clk;

    output [7:0] o_Output;
    output [7:0] o_Output_2;
    output [7:0] o_Output_3;
    output [7:0] o_Output_4;
    output [7:0] o_Output_5;
    output [7:0] o_Output_6;
    output [7:0] o_Output_7;
    output [7:0] o_Output_8;
    output [7:0] o_Output_9;
    output [7:0] o_Output_10;

    assign	o_Output  = 8'h01;
    assign	o_Output_2 = 8'h02; 
    assign	o_Output_3 = 8'h04;
    assign	o_Output_4 = 8'h08;
    assign	o_Output_5 = 8'h10;
    assign	o_Output_6 = 8'h20;
    assign	o_Output_7 = 8'h40;
    assign	o_Output_8 = 8'h80;
    assign	o_Output_9 = 8'h1b;
    assign	o_Output_10 = 8'h36;	 

   

endmodule