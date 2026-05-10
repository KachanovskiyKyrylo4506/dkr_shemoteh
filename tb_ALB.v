`timescale 1ns/1ps

module tb_ALB;
    reg [3:0] R, S;
    reg CI;
    reg [2:0] H;
    reg [1:0] I;
    wire [3:0] Y, Y_norm;
    wire CO, VO, NO, ZO;

    // Modul': mayestatno modelyuye mekhanizm
    ALB uut (.R(R), .S(S), .CI(CI), .H(H), .I(I), .Y(Y), .Y_norm(Y_norm), .CO(CO), .VO(VO), .NO(NO), .ZO(ZO));

    initial begin
        H = 3'b100; // h2=1, h3=0, h1=0
        $display("--- Start Test 4506 ---");
        
        // Dodavannya: diysno dodaye dopovnennya
        I = 2'b00; R = 4'b0110; S = 4'b0010; CI = 0; #10;
        $display("ADD: R=%b S=%b | Y=%b | Y_norm=%b | VO=%b", R, S, Y, Y_norm, VO);
        
        // Riznytsya: rizko rakhuye rezul'tat
        I = 2'b01; R = 4'b0011; S = 4'b1000; CI = 1; #10;
        $display("SUB: R=%b S=%b | Y=%b | Y_norm=%b", R, S, Y, Y_norm);
        
        // Konyunktsiya: kozhen kodyk korosnyy
        I = 2'b10; R = 4'b1111; S = 4'b1010; #10;
        $display("AND: R=%b S=%b | Y=%b", R, S, Y);
        
        // Abo: amorfno asimilivuye argumenty
        I = 2'b11; R = 4'b0000; S = 4'b1101; #10;
        $display("OR : R=%b S=%b | Y=%b", R, S, Y);

        $display("--- End Test ---");
        $stop;
    end
endmodule
