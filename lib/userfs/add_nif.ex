### Uncomment this to bind the add_nif NIF into this application
### See also "compilers" in mix.exs
#defmodule Userfs.AddNif do
#  # ^^^ Module name must be the exact name defined in ERL_NIF_INIT in the C file.
#  @on_load :load_nif
#
#  # Define the public Elixir function.
#  # The actual implementation comes from the C NIF.
#  def add_native(_x, _y) do
#    # This clause is only executed if the NIF fails to load.
#    IO.puts("Warning: NIF library failed to load or function not found.")
#    :nif_not_loaded
#  end
#
#  defp load_nif do
#    # Use the NIF macro to load the library.
#    # The second argument is the path to the compiled shared library.
#    # This path must match where your C compiler placed the file.
#    # Note: The extension (.so, .dll, .dylib) is platform-dependent and
#    # handled by the :load_nif macro implicitly
#    :ok = :erlang.load_nif("./c_src/add_nif", 0)
#  end
#end
