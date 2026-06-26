class Masthead < Formula
  desc "Local preview and packaging for Masthead themes"
  homepage "https://github.com/JoeriDijkstra/masthead-cli"
  url "https://github.com/JoeriDijkstra/masthead-cli/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "bbd6a9ee3c07b004bfcf2e2f374c051ce2304eebc30796a1ac1dc25751d25b95"
  license "MIT"
  head "https://github.com/JoeriDijkstra/masthead-cli.git", branch: "main"

  depends_on "elixir" => :build
  # The escript bundles the Elixir/app BEAM files but not the Erlang runtime,
  # so Erlang is required to run it.
  depends_on "erlang"

  def install
    ENV["MIX_ENV"] = "prod"
    # Keep mix/hex state inside the build dir, out of the sandboxed $HOME.
    ENV["MIX_HOME"] = buildpath/".mix"
    ENV["HEX_HOME"] = buildpath/".hex"

    system "mix", "local.hex", "--force"
    system "mix", "local.rebar", "--force"
    system "mix", "deps.get"
    system "mix", "escript.build"

    # The escript is a BEAM archive built against this formula's Erlang. Its
    # `#!/usr/bin/env escript` shebang would otherwise run under whatever
    # `escript` is first on the user's PATH — an older OTP there can't load
    # newer BEAM files and fails with "corrupt atom table". Stash the escript
    # in libexec and run it through our own pinned Erlang.
    libexec.install "masthead"
    (bin/"masthead").write <<~SH
      #!/bin/bash
      exec "#{Formula["erlang"].opt_bin}/escript" "#{libexec}/masthead" "$@"
    SH
  end

  test do
    assert_match "masthead #{version}", shell_output("#{bin}/masthead version")
  end
end
