# Copyright (C) 2026 AlgoX2 Corp
# SPDX-License-Identifier: Apache-2.0

class X2Server < Formula
  desc "AlgoX2 streaming data platform: server binaries"
  homepage "https://algox2.com"
  url "https://github.com/algox2/x2sdk/releases/download/v0.2.10/x2-server-0.2.10.Darwin-arm64.tar.gz"
  version "0.2.10"
  sha256 "979e445e017effc647a0f4380396766e46709b82c89d4fdd3c4a464402e06919"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos
  depends_on "coreutils"
  depends_on "libxcrypt"
  depends_on "lz4"
  depends_on "openssl@3"
  depends_on "snappy"
  depends_on "zstd"

  def install
    rm "bin/x2-server-prereq"
    prefix.install "LICENSE-server.md"
    libexec.install Dir["*"]
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def caveats
    <<~EOS
      The X2 tools run from the root of the release: they read data, start
      bin/<tool> and write temp/, all in the current directory.  Run an
      instance from a directory of your own that links the release's parts:
        mkdir -p ~/x2 && cd ~/x2
        for d in bin lib test x2 x2sdk; do ln -sfn #{opt_libexec}/$d $d; done
        ln -sfn x2/data data
        x2sup -temp

      X2 processes share memory through /Volumes/shm, and x2sup creates it
      if it is not present.

      The X2 server binaries are licensed under the AlgoX2 Evaluation License 1.0
      (#{opt_prefix}/LICENSE-server.md).  Use beyond evaluation and testing needs a
      commercial license from AlgoX2: https://algox2.com/contact
    EOS
  end

  test do
    system bin/"x2sup", "-sig"
  end
end
