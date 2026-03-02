SRC_ASM=boot.s

OBJ_ASM=$(SRC_ASM:%.s=obj/%.o)


SRC_C=kernel.c

OBJ_C=$(SRC_C:%.c=obj/%.o)


LINKER=linker.ld

ASMT=i386-elf-as

NAME=kfs

GCC=gcc

GCC_FLAGS= -std=gnu99 -ffreestanding -O2 -Wall -Wextra -m32

LINK_FLAGS= -ffreestanding -O2 -nostdlib -nodefaultlibs -m32

all: $(NAME) image usr

#--directory for package grub-pc-bin
image: $(NAME) usr
	mkdir -p isodir/boot/grub
	cp $(NAME) isodir/boot/$(NAME)
	cp grub.cfg isodir/boot/grub/grub.cfg
	grub-mkrescue -o $(NAME).iso isodir --directory=./usr/lib/grub/i386-pc 

usr:
	apt download grub-pc-bin
	dpkg -x grub-pc-bin* .

$(NAME) : $(OBJ_ASM) $(OBJ_C)
	$(GCC) -T $(LINKER) -o $(NAME) $(LINK_FLAGS) $(OBJ_C) $(OBJ_ASM) 

obj/%.o: %.s
	$(ASMT) -o $@ $<

obj/%.o: %.c
	$(GCC) -c $< -o $@ $(GCC_FLAGS)

clean:
	rm -f $(OBJ_ASM) $(OBJ_C) $(NAME) -r isodir

fclean: clean
	rm -f $(NAME).iso

re : fclean
	make all
