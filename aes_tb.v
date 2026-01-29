`timescale 1ns / 1ps
module aes_tb;

  reg clk;
  reg [127:0] plaintext;
  reg [127:0] key;
  wire [127:0] ciphertext;

  // Instantiate the AES encryption top module
  encryption uut (
    .clk(clk),
    .i_Key(key),
    .i_Plain_Text(plaintext),
    .o_Cipher_Text(ciphertext)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period = 100MHz clock
  end

  // VCD dump for waveform
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, aes_tb);
  end

  // Main stimulus
  initial begin
    // Initialize inputs
    plaintext = 128'h3243f6a8885a308d313198a2e0370734;
    key       = 128'h2b7e151628aed2a6abf7158809cf4f3c;

    // Wait for propagation
    #100;    // let it process
    $display("Time=%0t Ciphertext=%h", $time, ciphertext);

    #500;    // run longer for final value to appear
    $display("Final Ciphertext=%h", ciphertext);

    $finish;
  end

endmodule
