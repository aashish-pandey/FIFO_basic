module fifo #(
    parameter DEPTH = 8,
    parameter WIDTH = 8
) (
    input logic clk, 
    input logic rst,

    input logic w_en,
    input logic r_en,

    input logic [WIDTH-1:0] din,
    output logic [WIDTH-1:0] dout,

    output logic full, 
    output logic empty


);

localparam ADDR_WIDTH = $clog2(DEPTH);

logic [WIDTH-1:0] mem[DEPTH-1:0];
logic [ADDR_WIDTH:0] read_ptr, write_ptr;


//write logic 
always_ff @(posedge clk or posedge rst) begin
    if(rst)begin
        write_ptr <= 0;
    end
    else if(w_en && !full) begin
            mem[write_ptr[ADDR_WIDTH-1:0]] <= din;
            write_ptr <= write_ptr + 1;
        end
end

//read logic
always_ff @(posedge clk or posedge rst) begin
    if(rst) begin
        read_ptr <= 0;
        dout <= '0;
    end
    else if (r_en && !empty) begin
        dout <= mem[read_ptr[ADDR_WIDTH-1:0]];
        read_ptr <= read_ptr + 1;
    end
end

//empty logic 
assign empty = (read_ptr == write_ptr);
assign full = (read_ptr[ADDR_WIDTH] != write_ptr[ADDR_WIDTH]) && 
                (read_ptr[ADDR_WIDTH-1:0] == write_ptr[ADDR_WIDTH-1:0]);


endmodule