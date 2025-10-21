#include <erl_nif.h>

static ERL_NIF_TERM add(ErlNifEnv* env, int argc, const ERL_NIF_TERM argv[])
{
    // 1. Declare variables for input C types
    int x, y, sum;
    // 2. Convert Elixir arguments (argv) to C types
    if (!enif_get_int(env, argv[0], &x) ||
        !enif_get_int(env, argv[1], &y)) {
        return enif_make_badarg(env); // Return an error if arguments are not integers
    }

    sum = x + y;
    return enif_make_int(env, sum);
}

// Function array: lists the NIF functions (name, arity, C function pointer)
static ErlNifFunc nif_funcs[] = {
{"add_native", 2, add}
};

// NIF library initialization function
ERL_NIF_INIT(Elixir.Userfs.AddNif, nif_funcs, NULL, NULL, NULL, NULL)
