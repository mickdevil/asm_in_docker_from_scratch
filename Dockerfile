FROM gcc:trixie AS asm_compiler

COPY ./hello_asm.S /hello_asm.S

RUN gcc -nostdlib -static hello_asm.S -o asm_hello_world


FROM	scratch
COPY --from=asm_compiler --chmod=0755 ./asm_hello_world /asm_hello_world
CMD	["/asm_hello_world"]
