`timescale 1ns / 1ps

module encryption (
    clk,
    i_Key,
    i_Plain_Text,
    o_Cipher_Text
    );


    localparam SIZE = 128;

    input clk;
    input [SIZE - 1:0] i_Plain_Text;
    input [SIZE - 1:0] i_Key;
    
    output [SIZE - 1:0] o_Cipher_Text;

    wire [SIZE - 1:0] w_Key_S;
    wire [SIZE - 1:0] w_Key_S0;
    wire [SIZE - 1:0] w_Key_S1;
    wire [SIZE - 1:0] w_Key_S2;
    wire [SIZE - 1:0] w_Key_S3;
    wire [SIZE - 1:0] w_Key_S4;
    wire [SIZE - 1:0] w_Key_S5;
    wire [SIZE - 1:0] w_Key_S6;
    wire [SIZE - 1:0] w_Key_S7;
    wire [SIZE - 1:0] w_Key_S8;
    wire [SIZE - 1:0] w_Key_S9;


    wire [SIZE - 1:0] w_R_Cipher_Text; 
    wire [SIZE - 1:0] w_R0_Cipher_Text; 
    wire [SIZE - 1:0] w_R1_Cipher_Text; 
    wire [SIZE - 1:0] w_R2_Cipher_Text; 
    wire [SIZE - 1:0] w_R3_Cipher_Text; 
    wire [SIZE - 1:0] w_R4_Cipher_Text; 
    wire [SIZE - 1:0] w_R5_Cipher_Text; 
    wire [SIZE - 1:0] w_R6_Cipher_Text; 
    wire [SIZE - 1:0] w_R7_Cipher_Text; 
    wire [SIZE - 1:0] w_R8_Cipher_Text;
    wire [SIZE - 1:0] w_R9_Cipher_Text;

    assign w_R_Cipher_Text = i_Plain_Text ^ w_Key_S;


    key_expansion a0 (
        clk,
        i_Key, 
        w_Key_S,
        w_Key_S0,
        w_Key_S1,
        w_Key_S2,
        w_Key_S3,
        w_Key_S4,
        w_Key_S5,
        w_Key_S6,
        w_Key_S7,
        w_Key_S8,
        w_Key_S9
        );


    round Round_0 (
        clk,
        w_R_Cipher_Text,
        w_Key_S0,
        w_R0_Cipher_Text
        );


    round Round_1 (
        clk,
        w_R0_Cipher_Text,
        w_Key_S1,
        w_R1_Cipher_Text
        );


    round Round_2 (
        clk,
        w_R1_Cipher_Text,
        w_Key_S2,
        w_R2_Cipher_Text
        );


    round Round_3 (
        clk,
        w_R2_Cipher_Text,
        w_Key_S3,
        w_R3_Cipher_Text
        );


    round Round_4(
        clk,
        w_R3_Cipher_Text,
        w_Key_S4,
        w_R4_Cipher_Text
        );


    round Round_5(
        clk,
        w_R4_Cipher_Text,
        w_Key_S5,
        w_R5_Cipher_Text
        );


    round Round_6(
        clk,
        w_R5_Cipher_Text,
        w_Key_S6,
        w_R6_Cipher_Text
        );


    round Round_7(
        clk,
        w_R6_Cipher_Text,
        w_Key_S7,
        w_R7_Cipher_Text
        );


    round Round_8 (
        clk,
        w_R7_Cipher_Text,
        w_Key_S8,
        w_R8_Cipher_Text
        );


    last_round Round_9 (
        clk,
        w_R8_Cipher_Text,
        w_Key_S9,
        w_R9_Cipher_Text
        );

    assign o_Cipher_Text = w_R9_Cipher_Text;

endmodule









module key_expansion ( 
   clk,
   i_Key,
   o_Key_S0,
   o_Key_S1,
   o_Key_S2,
   o_Key_S3,
   o_Key_S4,
   o_Key_S5,
   o_Key_S6,
   o_Key_S7,
   o_Key_S8,
   o_Key_S9,
   o_Key_S10
   );


   input clk;
   input	[127:0] i_Key;

   output [127:0] o_Key_S0;
   output [127:0] o_Key_S1;
   output [127:0] o_Key_S2;
   output [127:0] o_Key_S3;
   output [127:0] o_Key_S4;
   output [127:0] o_Key_S5;
   output [127:0] o_Key_S6;
   output [127:0] o_Key_S7;
   output [127:0] o_Key_S8;
   output [127:0] o_Key_S9;
   output [127:0] o_Key_S10;

   reg [31:0] r_W_0;
   reg [31:0] r_W_1;
   reg [31:0] r_W_2;
   reg [31:0] r_W_3;
   reg [31:0] r_W_4;
   reg [31:0] r_W_5;
   reg [31:0] r_W_6;
   reg [31:0] r_W_7;
   reg [31:0] r_W_8;
   reg [31:0] r_W_9;
   reg [31:0] r_W_10;
   reg [31:0] r_W_11;
   reg [31:0] r_W_12;
   reg [31:0] r_W_13;
   reg [31:0] r_W_14;
   reg [31:0] r_W_15;
   reg [31:0] r_W_16;
   reg [31:0] r_W_17;
   reg [31:0] r_W_18;
   reg [31:0] r_W_19;
   reg [31:0] r_W_20;
   reg [31:0] r_W_21;
   reg [31:0] r_W_22;
   reg [31:0] r_W_23;
   reg [31:0] r_W_24;
   reg [31:0] r_W_25;
   reg [31:0] r_W_26;
   reg [31:0] r_W_27;
   reg [31:0] r_W_28;
   reg [31:0] r_W_29;
   reg [31:0] r_W_30;
   reg [31:0] r_W_31;
   reg [31:0] r_W_32;
   reg [31:0] r_W_33;
   reg [31:0] r_W_34;
   reg [31:0] r_W_35;
   reg [31:0] r_W_36;
   reg [31:0] r_W_37;
   reg [31:0] r_W_38;
   reg [31:0] r_W_39;
   reg [31:0] r_W_40;
   reg [31:0] r_W_41;
   reg [31:0] r_W_42;
   reg [31:0] r_W_43;
   
   wire [31:0] w_Sub_Word;
   wire [31:0] w_Sub_Word2;
   wire [31:0] w_Sub_Word3;
   wire [31:0] w_Sub_Word4;
   wire [31:0] w_Sub_Word5;
   wire [31:0] w_Sub_Word6;
   wire [31:0] w_Sub_Word7;
   wire [31:0] w_Sub_Word8;
   wire [31:0] w_Sub_Word9;
   wire [31:0] w_Sub_Word10;	
      		
   wire	[7:0]	 w_Round_Constant;
   wire [7:0]   w_Round_Constant_2;
   wire [7:0]   w_Round_Constant_3;
   wire [7:0]   w_Round_Constant_4;
   wire [7:0]   w_Round_Constant_5;
   wire [7:0]   w_Round_Constant_6;
   wire [7:0]   w_Round_Constant_7;
   wire [7:0]   w_Round_Constant_8;
   wire [7:0]   w_Round_Constant_9;
   wire [7:0]   w_Round_Constant_10;	

   always @* begin
   
      r_W_0  =  i_Key[127:096];

      r_W_1  =  i_Key[095:064];

      r_W_2  =  i_Key[063:032];

      r_W_3  =  i_Key[031 - 1:000];

      r_W_4  =  i_Key[127:096] ^ w_Sub_Word ^ {8'h01,24'b0};
 
      r_W_5  =  i_Key[095:064] ^ i_Key[127:096] ^ w_Sub_Word ^ {8'h01,24'b0};

      r_W_6  =  i_Key[063:032] ^ i_Key[095:064] ^ i_Key[127:096] ^ w_Sub_Word ^ {8'h01,24'b0}; 

      r_W_7  =  i_Key[127:096] ^ i_Key[095:064] ^ i_Key[063:032] ^ i_Key[031 - 1:000] ^ w_Sub_Word ^ {8'h01,24'b0};

      r_W_8  =  r_W_4 ^ w_Sub_Word2 ^ {w_Round_Constant_2,24'b0};

      r_W_9  =  r_W_5 ^ r_W_4 ^ w_Sub_Word2 ^ {w_Round_Constant_2,24'b0};

      r_W_10  =  r_W_6 ^r_W_5 ^ r_W_4 ^ w_Sub_Word2 ^ {w_Round_Constant_2,24'b0}; 

      r_W_11  =  r_W_7 ^r_W_6 ^ r_W_5 ^ r_W_4 ^ w_Sub_Word2 ^ {w_Round_Constant_2,24'b0};

      r_W_12  =  r_W_8 ^ w_Sub_Word3 ^ {w_Round_Constant_3,24'b0};

      r_W_13  =  r_W_8 ^ r_W_9^w_Sub_Word3 ^ {w_Round_Constant_3,24'b0};

      r_W_14  =  r_W_8 ^ r_W_9 ^ r_W_10 ^ w_Sub_Word3 ^ {w_Round_Constant_3,24'b0}; 

      r_W_15  =  r_W_8 ^ r_W_9 ^ r_W_10 ^ r_W_11 ^ w_Sub_Word3 ^ {w_Round_Constant_3,24'b0};

      r_W_16  =  r_W_12 ^ w_Sub_Word4 ^ {w_Round_Constant_4,24'b0};

      r_W_17  =  r_W_12 ^ r_W_13 ^ w_Sub_Word4 ^ {w_Round_Constant_4,24'b0};

      r_W_18  =  r_W_12 ^ r_W_13 ^ r_W_14 ^ w_Sub_Word4 ^ {w_Round_Constant_4,24'b0}; 

      r_W_19  =  r_W_12 ^ r_W_13 ^ r_W_14 ^ r_W_15 ^ w_Sub_Word4 ^ {w_Round_Constant_4,24'b0};

      r_W_20  =  r_W_16 ^ w_Sub_Word5 ^ {w_Round_Constant_5,24'b0};

      r_W_21  =  r_W_16 ^ r_W_17 ^ w_Sub_Word5 ^ {w_Round_Constant_5,24'b0};

      r_W_22  =  r_W_16 ^ r_W_17 ^ r_W_18 ^ w_Sub_Word5 ^ {w_Round_Constant_5,24'b0}; 

      r_W_23  =  r_W_16 ^ r_W_17 ^ r_W_18 ^ r_W_19 ^ w_Sub_Word5 ^ {w_Round_Constant_5,24'b0};

      r_W_24  =  r_W_20 ^ w_Sub_Word6^{w_Round_Constant_6,24'b0};

      r_W_25  =  r_W_20 ^ r_W_21 ^ w_Sub_Word6 ^ {w_Round_Constant_6,24'b0};

      r_W_26  =  r_W_20 ^ r_W_21 ^ r_W_22 ^ w_Sub_Word6 ^ {w_Round_Constant_6,24'b0}; 

      r_W_27  =  r_W_20 ^ r_W_21 ^ r_W_22 ^ r_W_23 ^ w_Sub_Word6 ^ {w_Round_Constant_6,24'b0};

      r_W_28  =  r_W_24 ^ w_Sub_Word7 ^ {w_Round_Constant_7,24'b0};

      r_W_29  =  r_W_24 ^ r_W_25 ^ w_Sub_Word7 ^ {w_Round_Constant_7,24'b0};

      r_W_30  =  r_W_24 ^ r_W_25 ^ r_W_26 ^ w_Sub_Word7 ^ {w_Round_Constant_7,24'b0}; 

      r_W_31  =  r_W_24 ^ r_W_25 ^ r_W_26 ^ r_W_27 ^ w_Sub_Word7 ^ {w_Round_Constant_7,24'b0};

      r_W_32  =  r_W_28 ^ w_Sub_Word8 ^ {w_Round_Constant_8,24'b0};

      r_W_33  =  r_W_28 ^ r_W_29 ^ w_Sub_Word8 ^ {w_Round_Constant_8,24'b0};

      r_W_34  =  r_W_28 ^ r_W_29 ^ r_W_30 ^ w_Sub_Word8 ^ {w_Round_Constant_8,24'b0}; 

      r_W_35  =  r_W_28 ^ r_W_29 ^ r_W_30 ^ r_W_31 ^ w_Sub_Word8 ^ {w_Round_Constant_8,24'b0};

      r_W_36  =  r_W_32 ^ w_Sub_Word9 ^ {w_Round_Constant_9,24'b0};

      r_W_37  =  r_W_32 ^r_W_33 ^ w_Sub_Word9 ^ {w_Round_Constant_9,24'b0};

      r_W_38  =  r_W_32 ^r_W_33 ^ r_W_34 ^ w_Sub_Word9 ^ {w_Round_Constant_9,24'b0}; 

      r_W_39  =  r_W_32 ^r_W_33 ^ r_W_34 ^ r_W_35 ^ w_Sub_Word9 ^ {w_Round_Constant_9,24'b0};

      r_W_40  =  r_W_36 ^ w_Sub_Word10 ^ {w_Round_Constant_10,24'b0};

      r_W_41  =  r_W_36 ^ r_W_37 ^ w_Sub_Word10 ^ {w_Round_Constant_10,24'b0};

      r_W_42  =  r_W_36 ^ r_W_37 ^ r_W_38 ^ w_Sub_Word10 ^ {w_Round_Constant_10,24'b0}; 

      r_W_43  =  r_W_36 ^ r_W_37 ^ r_W_38 ^ r_W_39 ^ w_Sub_Word10 ^ {w_Round_Constant_10,24'b0};

   end

   round_constant r1 (
      clk,
      w_Round_Constant,
      w_Round_Constant_2,
      w_Round_Constant_3,
      w_Round_Constant_4,
      w_Round_Constant_5,
      w_Round_Constant_6,
      w_Round_Constant_7,
      w_Round_Constant_8,
      w_Round_Constant_9,
      w_Round_Constant_10
      );


   sbox u0(
      r_W_3[23:16],
      w_Sub_Word[31:24]
      );


   sbox u1(	
      r_W_3[15:8],
      w_Sub_Word[23:16]
      );


   sbox u2(
      r_W_3[7:0],
      w_Sub_Word[15:8]
      );


   sbox u3(	
      r_W_3[31:24],
      w_Sub_Word[7:0]
      );
 

   sbox u4(	
      r_W_7[23:16],
      w_Sub_Word2[31:24]
      );


   sbox u5(	
      r_W_7[15:08],
      w_Sub_Word2[23:16]
      );


   sbox u6(	
      r_W_7[7:0],
      w_Sub_Word2[15:8]
      );


   sbox u7(	
      r_W_7[31:24],
      w_Sub_Word2[7:0]
      );
 

   sbox u8(	
      r_W_11[23:16],
      w_Sub_Word3[31:24]
      );


   sbox u9(	
      r_W_11[15:8],
      w_Sub_Word3[23:16]
      );


   sbox u10(
      r_W_11[7:0],
      w_Sub_Word3[15:08]
      );


   sbox u11(
      r_W_11[31:24],
      w_Sub_Word3[7:0]
      );
 

   sbox u12(
      r_W_15[23:16],
      w_Sub_Word4[31:24]
      );


   sbox u13(
      r_W_15[15:08],
      w_Sub_Word4[23:16]
      );


   sbox u14(
      r_W_15[7:0],
      w_Sub_Word4[15:8]
      );


   sbox u15(
      r_W_15[31:24],
      w_Sub_Word4[7:0]
      );


   sbox u16(
      r_W_19[23:16],
      w_Sub_Word5[31:24]
      );


   sbox u17(
      r_W_19[15:8],
      w_Sub_Word5[23:16]
      );


   sbox u18(
      r_W_19[7:0],
      w_Sub_Word5[15:8]
      );


   sbox u19(
      r_W_19[31:24],
      w_Sub_Word5[7:0]
      );
 

   sbox u20(
      r_W_23[23:16],
      w_Sub_Word6[31:24]
      );


   sbox u21(
      r_W_23[15:8],
      w_Sub_Word6[23:16]
      );


   sbox u22(
      r_W_23[7:0],
      w_Sub_Word6[15:8]
      );


   sbox u23(
      r_W_23[31:24],
      w_Sub_Word6[7:0]
      );
 
      
   sbox u24(
      r_W_27[23:16],
      w_Sub_Word7[31:24]
      );


   sbox u25(
      r_W_27[15:08],
      w_Sub_Word7[23:16]
      );


   sbox u26(
      r_W_27[7:0],
      w_Sub_Word7[15:8]
      );


   sbox u27(
      r_W_27[31:24],
      w_Sub_Word7[7:0]
      );


   sbox u28(
      r_W_31[23:16],
      w_Sub_Word8[31:24]	
      );


   sbox u29(
      r_W_31[15:08],
      w_Sub_Word8[23:16]	
      );


   sbox u30(
      r_W_31[7:0],
      w_Sub_Word8[15:8]	
      );


   sbox u31(
      r_W_31[31:24],
      w_Sub_Word8[7:0]
      );
 

   sbox u32(
      r_W_35[23:16],
      w_Sub_Word9[31:24]	
      );


   sbox u33(
      r_W_35[15:08],
      w_Sub_Word9[23:16]
      );


   sbox u34(
      r_W_35[7:0],
      w_Sub_Word9[15:8]
      );


   sbox u35(
      r_W_35[31:24],
      w_Sub_Word9[7:0]
      );
 

   sbox u36(
      r_W_39[23:16],
      w_Sub_Word10[31:24]	
      );


   sbox u37(
      r_W_39[15:08],
      w_Sub_Word10[23:16]
      );


   sbox u38(
      r_W_39[7:0],
      w_Sub_Word10[15:8]
      );


   sbox u39(
      r_W_39[31:24],
      w_Sub_Word10[7:0]	
      );
 
 
   assign o_Key_S0 = {r_W_0,r_W_1,r_W_2,r_W_3};
   assign o_Key_S1 = {r_W_4,r_W_5,r_W_6,r_W_7};
   assign o_Key_S2 = {r_W_8,r_W_9,r_W_10,r_W_11};
   assign o_Key_S3 = {r_W_12,r_W_13,r_W_14,r_W_15};
   assign o_Key_S4 = {r_W_16,r_W_17,r_W_18,r_W_19};
   assign o_Key_S5 = {r_W_20,r_W_21,r_W_22,r_W_23};
   assign o_Key_S6 = {r_W_24,r_W_25,r_W_26,r_W_27};
   assign o_Key_S7 = {r_W_28,r_W_29,r_W_30,r_W_31};
   assign o_Key_S8 = {r_W_32,r_W_33,r_W_34,r_W_35};
   assign o_Key_S9 = {r_W_36,r_W_37,r_W_38,r_W_39};
   assign o_Key_S10 = {r_W_40,r_W_41,r_W_42,r_W_43};

endmodule






module last_round (
    clk,
    i_Data,
    i_Key,
    o_Data
    );


    input clk;
    input [127:0] i_Data;
    input [127:0] i_Key;
    
    output [127:0] o_Data;

    wire [127:0] w_Sub_Data_Out;
    wire [127:0] w_Shift_Data_Out;

    sub_bytes s1(
        clk,
        i_Data,
        w_Sub_Data_Out
        );


    shift_rows s2(
        clk,
        w_Sub_Data_Out,
        w_Shift_Data_Out
        );

    assign o_Data = w_Shift_Data_Out ^ i_Key;

endmodule





module mix_column(
    clk,
    i_Data,
    o_Data
    );


    input clk;
    input [127:0] i_Data;

    output  [127:0] o_Data;

    wire [31:0] w_N1;
    wire [31:0] w_N2;
    wire [31:0] w_N3;
    wire [31:0] w_N4;
    wire [31:0] w_N_Tmp_Out1;
    wire [31:0] w_N_Tmp_Out2;
    wire [31:0] w_N_Tmp_Out3;
    wire [31:0] w_N_Tmp_Out4;

    assign w_N1 = i_Data[127:96];
    assign w_N2 = i_Data[95:64];
    assign w_N3 = i_Data[63:32];
    assign w_N4 = i_Data[31:0];


    mul_32 m1 (
        clk,
        w_N1,
        w_N_Tmp_Out1
        );


    mul_32 m2 (
        clk,
        w_N2,
        w_N_Tmp_Out2
        );


    mul_32 m3 (
        clk,
        w_N3,
        w_N_Tmp_Out3
        );


    mul_32 m4 (
        clk,
        w_N4,
        w_N_Tmp_Out4
        );


    assign o_Data = {w_N_Tmp_Out1 , w_N_Tmp_Out2 , w_N_Tmp_Out3 , w_N_Tmp_Out4};

endmodule    



module mul_2 (
    clk,
    i_Data,
    o_Data
    );


    input [7:0] i_Data;
    input clk;

    output reg [7:0] o_Data;
    
    always@(posedge clk)
        o_Data <= {i_Data[6:0],1'b0} ^ (8'h1b & {8{i_Data[7]}});

endmodule


module mul_3(
    clk,
    i_Data,
    o_Data
    );


    input clk;
    input [7:0] i_Data;

    output  [7:0] o_Data;

    wire [7:0] w_Temp_Output;

    mul_2  m1(
        clk,
        i_Data,
        w_Temp_Output
        );

    assign o_Data = w_Temp_Output ^ i_Data;
endmodule



module mul_32(
    clk,
    i_Data,
    o_Data
    );


    input clk;
    input [31:0]i_Data;

    output [31:0] o_Data;

    wire [7:0] w_Temp1;
    wire [7:0] w_Temp2;
    wire [7:0] w_Temp3;
    wire [7:0] w_Temp4;
    wire [7:0] w_M_Output0;
    wire [7:0] w_M_Output1;
    wire [7:0] w_M_Output2;
    wire [7:0] w_M_Output3;
    wire [7:0] w_M2_Tmp_Out1;
    wire [7:0] w_M2_Tmp_Out2;
    wire [7:0] w_M2_Tmp_Out3;
    wire [7:0] w_M2_Tmp_Out4;
    wire [7:0] w_M3_Tmp_Out1;
    wire [7:0] w_M3_Tmp_Out2;
    wire [7:0] w_M3_Tmp_Out3;
    wire [7:0] w_M3_Tmp_Out4;

    assign w_Temp1 = i_Data[31:24];
    assign w_Temp2 = i_Data[23:16];
    assign w_Temp3 = i_Data[15:8];
    assign w_Temp4 = i_Data[7:0];
    
    mul_2 m1 (
        clk,
        w_Temp1,
        w_M2_Tmp_Out1
        );


    mul_2 m2 (
        clk,
        w_Temp2,
        w_M2_Tmp_Out2
        );


    mul_2 m3 (
        clk,
        w_Temp3,
        w_M2_Tmp_Out3
        );


    mul_2 m4 (
        clk,
        w_Temp4,
        w_M2_Tmp_Out4
        );


    mul_3 m5( 
        clk,
        w_Temp1,
        w_M3_Tmp_Out1
        );


    mul_3 m6( 
        clk,
        w_Temp2,
        w_M3_Tmp_Out2
        );


    mul_3 m7( 
        clk,
        w_Temp3,
        w_M3_Tmp_Out3
        );


    mul_3 m8( 
        clk,
        w_Temp4,
        w_M3_Tmp_Out4
        );

    assign w_M_Output0 = w_M2_Tmp_Out1 ^ w_M3_Tmp_Out2 ^ w_Temp3 ^ w_Temp4;
    assign w_M_Output1 = w_Temp1 ^ w_M2_Tmp_Out2 ^ w_M3_Tmp_Out3 ^ w_Temp4;
    assign w_M_Output2 = w_Temp1 ^ w_Temp2 ^ w_M2_Tmp_Out3 ^ w_M3_Tmp_Out4;
    assign w_M_Output3 = w_M3_Tmp_Out1 ^ w_Temp2 ^ w_Temp3 ^ w_M2_Tmp_Out4;

    assign o_Data = {w_M_Output0,w_M_Output1,w_M_Output2,w_M_Output3};
endmodule




module round(
    clk,
    i_Data,
    i_Key,
    o_Data
    );


    input clk;
    input [127:0] i_Data;
    input [127:0] i_Key;

    output [127:0] o_Data;

    wire [127:0] w_Sub_Data_Out;
    wire [127:0] w_Shift_Data_Out;
    wire [127:0] w_Mix_Data_Out; 

    sub_bytes Sub_Bytes(
        clk,
        i_Data,
        w_Sub_Data_Out
        );


    shift_rows Shift_Rows(
        clk,
        w_Sub_Data_Out,
        w_Shift_Data_Out
        );


    mix_column Mix_Column(
        clk,
        w_Shift_Data_Out,
        w_Mix_Data_Out
        );

    assign o_Data = w_Mix_Data_Out ^ i_Key;

endmodule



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





module sbox (
   i_Data,
   o_Data
   );


   input [7:0] i_Data;
	
   output reg [7:0] o_Data;
	 
   always@(i_Data) begin
	 
      case (i_Data)          
         8'h00              : o_Data <= 8'h63;
         8'h01              : o_Data <= 8'h7c;
         8'h02              : o_Data <= 8'h77;
         8'h03              : o_Data <= 8'h7b;
         8'h04              : o_Data <= 8'hf2;
         8'h05              : o_Data <= 8'h6b;
         8'h06              : o_Data <= 8'h6f;
         8'h07              : o_Data <= 8'hc5;
         8'h08              : o_Data <= 8'h30;
         8'h09              : o_Data <= 8'h01;
         8'h0a              : o_Data <= 8'h67;
         8'h0b              : o_Data <= 8'h2b;
         8'h0c              : o_Data <= 8'hfe;
         8'h0d              : o_Data <= 8'hd7;
         8'h0e              : o_Data <= 8'hab;
         8'h0f              : o_Data <= 8'h76;
         /****************************************/
         8'h10              : o_Data <= 8'hca;
         8'h11              : o_Data <= 8'h82;
         8'h12              : o_Data <= 8'hc9;
         8'h13              : o_Data <= 8'h7d;
         8'h14              : o_Data <= 8'hfa;
         8'h15              : o_Data <= 8'h59;
         8'h16              : o_Data <= 8'h47;
         8'h17              : o_Data <= 8'hf0;
         8'h18              : o_Data <= 8'had;
         8'h19              : o_Data <= 8'hd4;
         8'h1a              : o_Data <= 8'ha2;
         8'h1b              : o_Data <= 8'haf;
         8'h1c              : o_Data <= 8'h9c;
         8'h1d              : o_Data <= 8'ha4;
         8'h1e              : o_Data <= 8'h72;
         8'h1f              : o_Data <= 8'hc0;
         /**********************************************/
         8'h20              : o_Data <= 8'hb7;
         8'h21              : o_Data <= 8'hfd;
         8'h22              : o_Data <= 8'h93;
         8'h23              : o_Data <= 8'h26;
         8'h24              : o_Data <= 8'h36;
         8'h25              : o_Data <= 8'h3f;
         8'h26              : o_Data <= 8'hf7;
         8'h27              : o_Data <= 8'hcc;
         8'h28              : o_Data <= 8'h34;
         8'h29              : o_Data <= 8'ha5;
         8'h2a              : o_Data <= 8'he5;
         8'h2b              : o_Data <= 8'hf1;
         8'h2c              : o_Data <= 8'h71;
         8'h2d              : o_Data <= 8'hd8;
         8'h2e              : o_Data <= 8'h31;
         8'h2f              : o_Data <= 8'h15;
         /*****************************************/
         8'h30              : o_Data <= 8'h04;
         8'h31              : o_Data <= 8'hc7;
         8'h32              : o_Data <= 8'h23;
         8'h33              : o_Data <= 8'hc3;
         8'h34              : o_Data <= 8'h18;
         8'h35              : o_Data <= 8'h96;
         8'h36              : o_Data <= 8'h05;
         8'h37              : o_Data <= 8'h9a;
         8'h38              : o_Data <= 8'h07;
         8'h39              : o_Data <= 8'h12;
         8'h3a              : o_Data <= 8'h80;
         8'h3b              : o_Data <= 8'he2;
         8'h3c              : o_Data <= 8'heb;
         8'h3d              : o_Data <= 8'h27;
         8'h3e              : o_Data <= 8'hb2;
         8'h3f              : o_Data <= 8'h75;
         /*******************************************/
         8'h40              : o_Data <= 8'h09;
         8'h41              : o_Data <= 8'h83;
         8'h42              : o_Data <= 8'h2c;
         8'h43              : o_Data <= 8'h1a;
         8'h44              : o_Data <= 8'h1b;
         8'h45              : o_Data <= 8'h6e;
         8'h46              : o_Data <= 8'h5a;
         8'h47              : o_Data <= 8'ha0;
         8'h48              : o_Data <= 8'h52;
         8'h49              : o_Data <= 8'h3b;
         8'h4a              : o_Data <= 8'hd6;
         8'h4b              : o_Data <= 8'hb3;
         8'h4c              : o_Data <= 8'h29;
         8'h4d              : o_Data <= 8'he3;
         8'h4e              : o_Data <= 8'h2f;
         8'h4f              : o_Data <= 8'h84;
         /**********************************************/
         8'h50              : o_Data <= 8'h53;
         8'h51              : o_Data <= 8'hd1;
         8'h52              : o_Data <= 8'h00;
         8'h53              : o_Data <= 8'hed;
         8'h54              : o_Data <= 8'h20;
         8'h55              : o_Data <= 8'hfc;
         8'h56              : o_Data <= 8'hb1;
         8'h57              : o_Data <= 8'h5b;
         8'h58              : o_Data <= 8'h6a;
         8'h59              : o_Data <= 8'hcb;
         8'h5a              : o_Data <= 8'hbe;
         8'h5b              : o_Data <= 8'h39;
         8'h5c              : o_Data <= 8'h4a;
         8'h5d              : o_Data <= 8'h4c;
         8'h5e              : o_Data <= 8'h58;
         8'h5f              : o_Data <= 8'hcf;
         /****************************************/
         8'h60              : o_Data <= 8'hd0;
         8'h61              : o_Data <= 8'hef;
         8'h62              : o_Data <= 8'haa;
         8'h63              : o_Data <= 8'hfb;
         8'h64              : o_Data <= 8'h43;
         8'h65              : o_Data <= 8'h4d;
         8'h66              : o_Data <= 8'h33;
         8'h67              : o_Data <= 8'h85;
         8'h68              : o_Data <= 8'h45;
         8'h69              : o_Data <= 8'hf9;
         8'h6a              : o_Data <= 8'h02;
         8'h6b              : o_Data <= 8'h7f;
         8'h6c              : o_Data <= 8'h50;
         8'h6d              : o_Data <= 8'h3c;
         8'h6e              : o_Data <= 8'h9f;
         8'h6f              : o_Data <= 8'ha8;
         /*********************************************/
         8'h70              : o_Data <= 8'h51;
         8'h71              : o_Data <= 8'ha3;
         8'h72              : o_Data <= 8'h40;
         8'h73              : o_Data <= 8'h8f;
         8'h74              : o_Data <= 8'h92;
         8'h75              : o_Data <= 8'h9d;
         8'h76              : o_Data <= 8'h38;
         8'h77              : o_Data <= 8'hf5;
         8'h78              : o_Data <= 8'hbc;
         8'h79              : o_Data <= 8'hb6;
         8'h7a              : o_Data <= 8'hda;
         8'h7b              : o_Data <= 8'h21;
         8'h7c              : o_Data <= 8'h10;
         8'h7d              : o_Data <= 8'hff;
         8'h7e              : o_Data <= 8'hf3;
         8'h7f              : o_Data <= 8'hd2;
         /********************************************/
         8'h80              : o_Data <= 8'hcd;
         8'h81              : o_Data <= 8'h0c;
         8'h82              : o_Data <= 8'h13;
         8'h83              : o_Data <= 8'hec;
         8'h84              : o_Data <= 8'h5f;
         8'h85              : o_Data <= 8'h97;
         8'h86              : o_Data <= 8'h44;
         8'h87              : o_Data <= 8'h17;
         8'h88              : o_Data <= 8'hc4;
         8'h89              : o_Data <= 8'ha7;
         8'h8a              : o_Data <= 8'h7e;
         8'h8b              : o_Data <= 8'h3d;
         8'h8c              : o_Data <= 8'h64;
         8'h8d              : o_Data <= 8'h5d;
         8'h8e              : o_Data <= 8'h19;
         8'h8f              : o_Data <= 8'h73;
         /***********************************************/
         8'h90              : o_Data <= 8'h60;
         8'h91              : o_Data <= 8'h81;
         8'h92              : o_Data <= 8'h4f;
         8'h93              : o_Data <= 8'hdc;
         8'h94              : o_Data <= 8'h22;
         8'h95              : o_Data <= 8'h2a;
         8'h96              : o_Data <= 8'h90;
         8'h97              : o_Data <= 8'h88;
         8'h98              : o_Data <= 8'h46;
         8'h99              : o_Data <= 8'hee;
         8'h9a              : o_Data <= 8'hb8;
         8'h9b              : o_Data <= 8'h14;
         8'h9c              : o_Data <= 8'hde;
         8'h9d              : o_Data <= 8'h5e;
         8'h9e              : o_Data <= 8'h0b;
         8'h9f              : o_Data <= 8'hdb;
         /******************************************/
         8'ha0              : o_Data <= 8'he0;
         8'ha1              : o_Data <= 8'h32;
         8'ha2              : o_Data <= 8'h3a;
         8'ha3              : o_Data <= 8'h0a;
         8'ha4              : o_Data <= 8'h49;
         8'ha5              : o_Data <= 8'h06;
         8'ha6              : o_Data <= 8'h24;
         8'ha7              : o_Data <= 8'h5c;
         8'ha8              : o_Data <= 8'hc2;
         8'ha9              : o_Data <= 8'hd3;
         8'haa              : o_Data <= 8'hac;
         8'hab              : o_Data <= 8'h62;
         8'hac              : o_Data <= 8'h91;
         8'had              : o_Data <= 8'h95;
         8'hae              : o_Data <= 8'he4;
         8'haf              : o_Data <= 8'h79;
         /******************************************/
         8'hb0              : o_Data <= 8'he7;
         8'hb1              : o_Data <= 8'hc8;
         8'hb2              : o_Data <= 8'h37;
         8'hb3              : o_Data <= 8'h6d;
         8'hb4              : o_Data <= 8'h8d;
         8'hb5              : o_Data <= 8'hd5;
         8'hb6              : o_Data <= 8'h4e;
         8'hb7              : o_Data <= 8'ha9;
         8'hb8              : o_Data <= 8'h6c;
         8'hb9              : o_Data <= 8'h56;
         8'hba              : o_Data <= 8'hf4;
         8'hbb              : o_Data <= 8'hea;
         8'hbc              : o_Data <= 8'h65;
         8'hbd              : o_Data <= 8'h7a;
         8'hbe              : o_Data <= 8'hae;
         8'hbf              : o_Data <= 8'h08;
         /****************************************/
         8'hc0              : o_Data <= 8'hba;
         8'hc1              : o_Data <= 8'h78;
         8'hc2              : o_Data <= 8'h25;
         8'hc3              : o_Data <= 8'h2e;
         8'hc4              : o_Data <= 8'h1c;
         8'hc5              : o_Data <= 8'ha6;
         8'hc6              : o_Data <= 8'hb4;
         8'hc7              : o_Data <= 8'hc6;
         8'hc8              : o_Data <= 8'he8;
         8'hc9              : o_Data <= 8'hdd;
         8'hca              : o_Data <= 8'h74;
         8'hcb              : o_Data <= 8'h1f;
         8'hcc              : o_Data <= 8'h4b;
         8'hcd              : o_Data <= 8'hbd;
         8'hce              : o_Data <= 8'h8b;
         8'hcf              : o_Data <= 8'h8a;
         /****************************************/
         8'hd0              : o_Data <= 8'h70;
         8'hd1              : o_Data <= 8'h3e;
         8'hd2              : o_Data <= 8'hb5;
         8'hd3              : o_Data <= 8'h66;
         8'hd4              : o_Data <= 8'h48;
         8'hd5              : o_Data <= 8'h03;
         8'hd6              : o_Data <= 8'hf6;
         8'hd7              : o_Data <= 8'h0e;
         8'hd8              : o_Data <= 8'h61;
         8'hd9              : o_Data <= 8'h35;
         8'hda              : o_Data <= 8'h57;
         8'hdb              : o_Data <= 8'hb9;
         8'hdc              : o_Data <= 8'h86;
         8'hdd              : o_Data <= 8'hc1;
         8'hde              : o_Data <= 8'h1d;
         8'hdf              : o_Data <= 8'h9e;
         /*******************************************/
         8'he0              : o_Data <= 8'he1;
         8'he1              : o_Data <= 8'hf8;
         8'he2              : o_Data <= 8'h98;
         8'he3              : o_Data <= 8'h11;
         8'he4              : o_Data <= 8'h69;
         8'he5              : o_Data <= 8'hd9;
         8'he6              : o_Data <= 8'h8e;
         8'he7              : o_Data <= 8'h94;
         8'he8              : o_Data <= 8'h9b;
         8'he9              : o_Data <= 8'h1e;
         8'hea              : o_Data <= 8'h87;
         8'heb              : o_Data <= 8'he9;
         8'hec              : o_Data <= 8'hce;
         8'hed              : o_Data <= 8'h55;
         8'hee              : o_Data <= 8'h28;
         8'hef              : o_Data <= 8'hdf;
         /****************************************/
         8'hf0              : o_Data <= 8'h8c;
         8'hf1              : o_Data <= 8'ha1;
         8'hf2              : o_Data <= 8'h89;
         8'hf3              : o_Data <= 8'h0d;
         8'hf4              : o_Data <= 8'hbf;
         8'hf5              : o_Data <= 8'he6;
         8'hf6              : o_Data <= 8'h42;
         8'hf7              : o_Data <= 8'h68;
         8'hf8              : o_Data <= 8'h41;
         8'hf9              : o_Data <= 8'h99;
         8'hfa              : o_Data <= 8'h2d;
         8'hfb              : o_Data <= 8'h0f;
         8'hfc              : o_Data <= 8'hb0;
         8'hfd              : o_Data <= 8'h54;
         8'hfe              : o_Data <= 8'hbb;
         8'hff              : o_Data <= 8'h16;
         default            : o_Data <= 8'h00;
      endcase
   end

endmodule








//----------------------------------------------------------
// Corrected AES ShiftRows
//----------------------------------------------------------
module shift_rows(
    input clk,
    input  [127:0] i_Data,
    output reg [127:0] o_Data
);

  // On AES: bytes are shifted per row in 4x4 matrix form
  always @(posedge clk) begin
    o_Data[127:120] <= i_Data[127:120]; // Row0: no shift
    o_Data[119:112] <= i_Data[87:80];
    o_Data[111:104] <= i_Data[47:40];
    o_Data[103:96]  <= i_Data[7:0];

    o_Data[95:88]   <= i_Data[95:88];   // Row1: shift left by 1
    o_Data[87:80]   <= i_Data[55:48];
    o_Data[79:72]   <= i_Data[15:8];
    o_Data[71:64]   <= i_Data[103:96];

    o_Data[63:56]   <= i_Data[63:56];   // Row2: shift left by 2
    o_Data[55:48]   <= i_Data[23:16];
    o_Data[47:40]   <= i_Data[111:104];
    o_Data[39:32]   <= i_Data[71:64];

    o_Data[31:24]   <= i_Data[31:24];   // Row3: shift left by 3
    o_Data[23:16]   <= i_Data[119:112];
    o_Data[15:8]    <= i_Data[79:72];
    o_Data[7:0]     <= i_Data[39:32];
  end
endmodule






module sub_bytes(
  clk,
  i_Data,
  o_S_Data
  );


  input clk;
  input [127:0] i_Data;

  output reg [127:0] o_S_Data;

  wire [127:0] w_Tmp_Output;
		
  sbox S_Box_0 (
    i_Data[127:120],
    w_Tmp_Output[127:120] 
    );


  sbox S_Box_1 ( 
    i_Data[119:112],
    w_Tmp_Output[119:112] 
    );


  sbox S_Box_2 ( 
    i_Data[111:104],
    w_Tmp_Output[111:104] 
    );


  sbox S_Box_3 ( 
    i_Data[103:96],
    w_Tmp_Output[103:96] 
    );


  sbox S_Box_4 (
    i_Data[95:88],
    w_Tmp_Output[95:88] 
    );


  sbox S_Box_5 (
    i_Data[87:80],
    w_Tmp_Output[87:80] 
    );


  sbox S_Box_6 (
    i_Data[79:72],
    w_Tmp_Output[79:72] 
    );


  sbox S_Box_7 (
    i_Data[71:64],
    w_Tmp_Output[71:64] 
    );


  sbox S_Box_8 (
    i_Data[63:56],w_Tmp_Output[63:56] 
    );


  sbox S_Box_9 (
    i_Data[55:48],
    w_Tmp_Output[55:48] 
    );


  sbox S_Box_10 (
    i_Data[47:40],
    w_Tmp_Output[47:40] 
    );


  sbox S_Box_11 (
    i_Data[39:32],
    w_Tmp_Output[39:32]  
    );


  sbox S_Box_12 (
    i_Data[31:24],
    w_Tmp_Output[31:24] 
    );


  sbox S_Box_13 (
    i_Data[23:16],
    w_Tmp_Output[23:16] 
    );


   sbox S_Box_14 (
    i_Data[15:8],
    w_Tmp_Output[15:8] 
    );

   sbox S_Box_15(i_Data[7:0],w_Tmp_Output[7:0] );
	  
   always@(posedge clk) begin
       o_S_Data <= w_Tmp_Output;
   end

endmodule
