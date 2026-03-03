module MorraCinese(
    input [1:0] G1,
    input [1:0] G2,
    input clk,
    input INIZIA,
    output reg [1:0] MANCHE = 2'b00,
  output reg [4:0] CONTATORE = 5'b00000,
  output reg [1:0] ULTIMO_VINCITORE = 2'b00,
  output reg [1:0] PARTITA = 2'b00,
  output reg [2:0] stato = 3'b000,
  output reg [2:0] stato_prossimo = 3'b000);

  // Stati della FSM
localparam 
	START = 4'b000,
	V_G1 = 4'b001,
	V2_G1 = 4'b010,
	V3_G1 =  4'b011,
	V_G2 = 4'b100,
	V2_G2 = 4'b101,        
	V3_G2 = 4'b110,
 	not_active = 4'b111;

// registri
reg [2:0] STATO = START;
reg [2:0] STATO_PROSSIMO;    
reg [1:0] MOSSA_VINCENTE = 2'b00;
reg[4:0] MANCHE_MAX = 5'b00000;
  
reg M_MIN = 1'b0;
reg M_MAX = 1'b0;
  
always @(posedge clk) begin: update_state
    stato = stato_prossimo;
end

  
always @(posedge clk) begin: DATAPATH
  if (INIZIA == 1'b1) begin
        ULTIMO_VINCITORE <= 2'b00;
        MOSSA_VINCENTE <= 2'b00;
        CONTATORE <= 5'b00000;
        M_MIN <= 1'b0;
        M_MAX <= 1'b0;

      
      MANCHE_MAX = {G1, G2} + 5'b00100;
    end
  
  if (CONTATORE == MANCHE_MAX)begin
     M_MAX = 1'b1;
  end
  
  if(G1 == 2'b00 || G1 == 2'b00 )begin
    	ULTIMO_VINCITORE = 2'b00;
    	 MOSSA_VINCENTE = 2'b00;
  end
  else if(ULTIMO_VINCITORE == 2'b01 && G1 ==  MOSSA_VINCENTE) begin
   		 ULTIMO_VINCITORE = 2'b00;
   		 MOSSA_VINCENTE = G1;
  end
  else if(ULTIMO_VINCITORE == 2'b10 && G2 ==  MOSSA_VINCENTE) begin
   		 ULTIMO_VINCITORE = 2'b00;
   		 MOSSA_VINCENTE = G2;
  end
  else if(G1 == G2)begin
    	ULTIMO_VINCITORE = 2'b11;
    	 MOSSA_VINCENTE = 2'b00;
    	CONTATORE = CONTATORE + 1'b1;
    end 
 else if((G1 == 2'b01 && G2 == 2'b11)||(G1 == 2'b10 && G2 == 2'b01)||(G1 == 2'b11 && G2 == 2'b10)) begin //if G1 vincitore
     	 ULTIMO_VINCITORE = 2'b01;
   		 MOSSA_VINCENTE = G1;
  		 CONTATORE = CONTATORE + 1'b1;
  end
  else if((G1 == 2'b11 && G2 == 2'b01)||(G1 == 2'b10 && G2 == 2'b11)||(G1 == 2'b01 && G2 == 2'b10)) begin //if g2 vincitore
     	 ULTIMO_VINCITORE = 2'b10;
   		 MOSSA_VINCENTE = G2;
  		 CONTATORE = CONTATORE + 1'b1;
   end
 
  if(CONTATORE > 3)begin
     M_MIN = 1'b1;
  end
  
  if (CONTATORE == MANCHE_MAX)begin
     M_MAX = 1'b1;
  end
 end

  
  
  
 
    always @(stato, INIZIA, ULTIMO_VINCITORE, M_MIN ,M_MAX) 
    begin : FSM
        
       MANCHE = ULTIMO_VINCITORE;
      
      if (INIZIA == 1'b1 ) begin
                    PARTITA = 2'b00;
                    MANCHE = 2'b00;
              stato_prossimo = START;
      end   
      else if (ULTIMO_VINCITORE == 2'b00 ) begin
                    PARTITA = 2'b00;
                    MANCHE = 2'b00;
                end
        else case (stato)                       
        START:
          if(ULTIMO_VINCITORE == 2'b01) begin
              stato_prossimo = V_G1;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo = V_G2;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo = START;
          end   
            V_G1: 
            if(ULTIMO_VINCITORE == 2'b01) begin
              stato_prossimo = V2_G1;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo = START;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo = V_G1;
          end  
            V2_G1: 
            if(ULTIMO_VINCITORE == 2'b01) begin
              stato_prossimo =V3_G1;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo = V_G1;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo = V2_G1;
          end  
            V3_G1: 
                   if(ULTIMO_VINCITORE == 2'b01) begin
               stato_prossimo =  not_active;
              PARTITA = 2'b01;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo =  V2_G1;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo = V3_G1;
          end      
            V_G2: 
             if(ULTIMO_VINCITORE == 2'b01) begin
              stato_prossimo = START;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo =  V2_G2;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo =  V_G2;
          end  
            V2_G2: 
            if(ULTIMO_VINCITORE == 2'b01) begin
              stato_prossimo = V_G2;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo = V3_G2;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo = V2_G2;
          end    
          V3_G2: 
            if(ULTIMO_VINCITORE == 2'b01) begin
              stato_prossimo =  V2_G2;
          end else if (ULTIMO_VINCITORE == 2'b10) begin
              stato_prossimo =  not_active;
              PARTITA = 2'b10;
          end else if (ULTIMO_VINCITORE == 2'b11) begin
              stato_prossimo =  V3_G2;
          end  
           not_active:begin // WIN oppure not in game
               PARTITA = 2'b00;
               MANCHE = 2'b00; 
           end
     endcase

      
      if (M_MIN == 1'b1) begin
        if (stato_prossimo == START && M_MAX == 1'b1)begin
          PARTITA = 2'b11;
        end else if (stato_prossimo == V_G1 && M_MAX== 1'b1)begin
          PARTITA = 2'b01;
        end else if (stato_prossimo == V2_G1 ) begin 
          PARTITA = 2'b01; 
        end else if (stato_prossimo == V3_G1 ) begin 
          PARTITA = 2'b01;
        end else if (stato_prossimo == V_G2 && M_MAX == 1'b1)begin
          PARTITA = 2'b10;
        end else if (stato_prossimo == V2_G2 ) begin 
          PARTITA = 2'b10; 
        end else if (stato_prossimo == V3_G2 ) begin 
          PARTITA = 2'b10;
        end
      end
        
      
      if(PARTITA != 2'b00)begin
        stato_prossimo = not_active;
      end
    end  
    
endmodule
  
  

  
  
  