defmodule Userfs.Fs.ExpFS.Server do

  def server_mount(root) do
    Agent.start_link(fn -> %{:root => root} end)
  end

  def readdir(rootpid, path) do
    Agent.get(rootpid, &Map.get(&1, :root)) <> path
    |> File.ls
  end

  def getattr(rootpid, path) do
    Agent.get(rootpid, &Map.get(&1, :root)) <> path
    |> File.stat
  end

  def fileread(rootpid, path) do
    Agent.get(rootpid, &Map.get(&1, :root)) <> path
    |> File.read
  end
end
