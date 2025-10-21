defmodule Userfs.Fs.ExpFS.Client do

  use Userfs.Fs

  # Userfs.mount("/tmp/exp", User.Fs.ExpFS.Client, [remote: "/home/alh/src"])
  def userfs_init(_mount_point, opts) do
    {:ok, pid} = Userfs.Fs.ExpFS.Server.server_mount(opts[:remote])
    {:ok, %{:rootpid => pid}}
  end

  def userfs_readdir(state, path) do
    IO.inspect(state)
    case Userfs.Fs.ExpFS.Server.readdir(state[:rootpid], path) do
      {:ok, ls} -> {:ok, ls, state}
      {:error, :enoent} -> {:error, @error_noent, state}
    end
  end

  def userfs_getattr(state, path) do
    IO.puts("client getattr #{path}")
    case Userfs.Fs.ExpFS.Server.getattr(state[:rootpid], path) do
      {:ok, info} ->
        {type, size} = case info.type do
          :regular ->   {@attr_file, info.size}
          :directory -> {@attr_dir, 0}
          :symlink ->   {@attr_symlink, 0}
      _   -> {-1, 0}
        end
        {:ok, {info.mode, type, size}, state}
      {:error, :enoent} ->
        {:error, @error_noent, state}
      {:error, :eacces} ->
        # FIXME: There is no constant for @error_eacces
        {:error, :eacces, state}
    end
  end

  def userfs_readlink(state, "/link1") do
    {:ok, "file1", state}
  end
  def userfs_readlink(state, _) do
    {:error, @error_noent, state}
  end

def userfs_read(state, path) do
  case Userfs.Fs.ExpFS.Server.fileread(state[:rootpid], path) do
    {:ok, blob} -> {:ok, blob, state}
    {:error, :enoent } ->
      {:error, @error_noent, state}
    {:error, :eacces} ->
      # FIXME: There is no constant for @error_eacces
      {:error, :eacces, state}
  end
end

end
