; 分号之后都是注释
TIME equ 40

section .text

global expected_minutes_in_oven
expected_minutes_in_oven:
    mov rax, TIME
    ret

global remaining_minutes_in_oven
remaining_minutes_in_oven:
    ; 参数 rdi = 已烘烤分钟数
    mov rax, TIME
    sub rax, rdi
    ret

global preparation_time_in_minutes
preparation_time_in_minutes:
    ; 参数 rdi = 层数
    mov rax, 2
    imul rax, rdi
    ret

global elapsed_time_in_minutes
elapsed_time_in_minutes:
    ; 参数 rdi = 层数, rsi = 已烘烤分钟数
    ; 计算准备时间（层数 * 2）
    mov rax, 2
    imul rax, rdi          ; rax = 准备时间
    add rax, rsi           ; rax = 准备时间 + 已烘烤分钟
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif