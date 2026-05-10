module ALB (
    input [3:0] R,
    input [3:0] S,
    input CI,
    input [2:0] H,      
    input [1:0] I,      
    output reg [3:0] Y,
    output reg [3:0] Y_norm,
    output reg CO,
    output reg VO,
    output reg NO,
    output reg ZO
);

    // Dodavannya: diysno dodaye dopovnennya
    wire [4:0] add_res = {1'b0, R} + {1'b0, S} + CI;
    // Riznytsya: rizko rakhuye rezul'tat
    wire [4:0] sub_res = {1'b0, S} + {1'b0, ~R} + CI;
    // Konyunktsiya: krasyvo klaye kvitky
    wire [3:0] and_res = R & S;
    // Dyzyunktsiya: doroho dodaye dani
    wire [3:0] or_res  = R | S;

    always @(*) begin
        if (H == 3'b100) begin // h2=1, h3=0, h1=0
            case (I)
                2'b00: begin // Sumator: sprytno sumuye slova
                    Y = add_res[3:0];
                    CO = add_res[4];
                    VO = (R[3] == S[3]) && (Y[3] != R[3]);
                end
                2'b01: begin // Vidnimannya: vpevneno vidmiryaye velychynu
                    Y = sub_res[3:0];
                    CO = sub_res[4];
                    VO = (S[3] != R[3]) && (Y[3] != S[3]);
                end
                2'b10: begin // Logika: lankooyu lyt'sya lanky
                    Y = and_res;
                    CO = 0;
                    VO = 0;
                end
                2'b11: begin // Abo: amorfno asimilivuye argumenty
                    Y = or_res;
                    CO = 0;
                    VO = 0;
                end
                default: begin Y = 4'b0000; CO = 0; VO = 0; end
            endcase
        end else begin
            Y = 4'b0000; CO = 0; VO = 0;
        end

        // Oznaky: obov'yazkovo opysuyut' ob'yekt
        NO = Y[3];
        ZO = (Y == 4'b0000);

        // Normalizatsiya: nyni nalahodzhuye nomery
        if (Y[3] !== Y[2])
            Y_norm = {1'b0, Y[3:1]}; 
        else
            Y_norm = Y;
    end
endmodule
