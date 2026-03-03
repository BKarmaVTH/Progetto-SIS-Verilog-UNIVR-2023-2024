module MorraCinese_TB;
  reg [1:0] PRIMO;
  reg [1:0] SECONDO;
  reg INIZIAtb;
  reg [1:0] ULTIMO_VINCITOREtb;
  reg [4:0] CONTATOREtb;
  reg clktb;
  wire [1:0] MANCHEtb;
  wire [1:0] PARTITAtb;
  reg [2:0] statotb;
  reg [2:0] stato_prossimotb;  
  integer outf;
  integer tfb;
  integer test_num;

  // Istanziamento del modulo `MorraCinese`
  MorraCinese DUT (
    .G1(PRIMO),
    .G2(SECONDO),
    .ULTIMO_VINCITORE(ULTIMO_VINCITOREtb),
    .INIZIA(INIZIAtb),
    .CONTATORE(CONTATOREtb),
    .clk(clktb),
    .MANCHE(MANCHEtb),
    .PARTITA(PARTITAtb),
    .stato(statotb),
    .stato_prossimo(stato_prossimotb)
  );

 initial begin
   $monitor("Time = %0t | CONTATORE = %b | ULTIMO_VINCITORE = %b | INIZIA = %b | PRIMO = %b | SECONDO = %b | MANCHE = %b | PARTITA = %b |STATO= %b |STATO_prossimo= %b",
             $time, CONTATOREtb, ULTIMO_VINCITOREtb, INIZIAtb, PRIMO, SECONDO, MANCHEtb, PARTITAtb,statotb,stato_prossimotb);
  end

  

  task simulate();
    $fdisplay(tfb, "simulate %b %b %b %b %b", INIZIAtb, PRIMO[1], PRIMO[0], SECONDO[1], SECONDO[0]);
  endtask

  task display_output();
    $fdisplay(outf, "Outputs: %b %b %b %b", MANCHEtb[1], MANCHEtb[0], PARTITAtb[1], PARTITAtb[0]);
  endtask

  // Generazione del clock
  always
    #10 clktb = ~clktb;

  initial begin
    // Apertura dei file di output
    tfb = $fopen("testbench.script", "w");
    outf = $fopen("output_verilog.txt", "w");

    $dumpfile("dump.vcd");
    $dumpvars(1);

    $fdisplay(tfb, "read_blif FSMD.blif");

    clktb = 1'b1;

    // 1 
    test_num = 1;
    INIZIAtb = 1'b1;
    PRIMO = 2'b00;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();

   // 2
    test_num = 2;
    INIZIAtb = 1'b0;
    PRIMO = 2'b01;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();
  // 3
    test_num = 3;
    INIZIAtb = 1'b0;
  	PRIMO = 2'b00;
    SECONDO = 2'b11;
    simulate();
	#20;
    display_output();
    
   // 4
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b01;
    simulate();
    #20;
    display_output();

    // 5 
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
    
    //  6 
    INIZIAtb = 1'b0;
    PRIMO = 2'b10;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();

    //  7	
    INIZIAtb = 1'b0;
	PRIMO = 2'b10;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();

   //  8	
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b01;
    simulate();
  #20;
    display_output();

    // 9
    INIZIAtb = 1'b0;
    PRIMO = 2'b10;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();

    // 10
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b01;
    simulate();
    #20;
    display_output();

    // 11
    INIZIAtb = 1'b1;
    PRIMO = 2'b00;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();

  // 12
    INIZIAtb = 1'b0;
    PRIMO = 2'b10;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();

  // 13
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();

 // 14
    INIZIAtb = 1'b0;
    PRIMO = 2'b01;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();

  // 15
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();

  // 16
    INIZIAtb = 1'b0;
    PRIMO = 2'b01;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();
    
   // 17
    INIZIAtb = 1'b0;
    PRIMO = 2'b10;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
    
    // 18
    INIZIAtb = 1'b0;
    PRIMO = 2'b01;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
   // 19
    INIZIAtb = 1'b1;
    PRIMO = 2'b11;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
// 20
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
    // 21
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b01;
    simulate();
    #20;
    display_output();
    // 22
    INIZIAtb = 1'b0;
    PRIMO = 2'b01;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
    // 23
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b11;
    simulate();
    #20;
    display_output();
    // 24
    INIZIAtb = 1'b0;
    PRIMO = 2'b10;
    SECONDO = 2'b01;
    simulate();
    #20;
    display_output();
    // 25
    INIZIAtb = 1'b0;
    PRIMO = 2'b11;
    SECONDO = 2'b10;
    simulate();
    #20;
    display_output();
    
    $finish;
    $fclose(tfb);
    $fclose(outf);
end
endmodule
