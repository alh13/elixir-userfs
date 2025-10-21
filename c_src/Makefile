ERTS_INCDIR := $(shell erl -eval 'io:format("~s", [code:lib_dir(erts, include)]), halt().' -noshell)
EI_INCDIR := $(shell erl -eval 'io:format("~s", [code:lib_dir(erl_interface, include)]), halt().' -noshell)
EI_LIBDIR := $(shell erl -eval 'io:format("~s", [code:lib_dir(erl_interface, lib)]), halt().' -noshell)

all: add_nif

add_nif.o:
	gcc -I/home/alh/.asdf/installs/erlang/28.1/usr/include -c add_nif.c

add_nif: add_nif.o
	gcc -fPIC -shared -o add_nif.so add_nif.o

clean:
	rm -f add_nif.o add_nif
