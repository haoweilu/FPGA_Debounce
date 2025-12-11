module Debounce(
    input  clk,
    input  rst_n,               // active low reset
    input  btn,
    output led3, led2, led1, led0
);

    reg [3:0] counter;
    reg btn_n1;     // 前一拍按鍵
    reg btn_2;      // 邊緣偵測結果 (pulse)

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        btn_n1  <= 1'b1;   // active-low 按鍵的 idle 状态是 1
        counter <= 4'd0;
    end else begin
        btn_n1 <= btn;

        // detect falling edge
        if(btn_n1 == 1 && btn == 0) begin
            counter <= counter + 1;
        end
    end
end

    assign {led3,led2,led1,led0} = counter;

endmodule