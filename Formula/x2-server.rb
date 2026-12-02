# Copyright (C) 2026 AlgoX2 Corp
# SPDX-License-Identifier: Apache-2.0

class X2Server < Formula
  desc "AlgoX2 streaming data platform: server binaries"
  homepage "https://algox2.com"
  url "https://github.com/algox2/x2sdk/releases/download/v0.2.8/x2-server-0.2.8.Darwin-arm64.tar.gz"
  version "0.2.8"
  sha256 "54d7a9ee10bdc14dc62210a5dcdd28d841446414b7b5d2bfec7eb85be8b304ac"
  license all_of: ["PolyForm-Noncommercial-1.0.0", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos
  depends_on "coreutils"
  depends_on "libxcrypt"
  depends_on "lz4"
  depends_on "openssl@3"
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

      X2 processes share memory through a RAM disk at /Volumes/shm.  Mount it
      once after each boot, before the first x2sup:
        disk=$(hdiutil attach -nomount ram://16777216 | awk '{print $1}')
        diskutil erasevolume HFS+ shm $disk
        chmod 1777 /Volumes/shm

      The X2 server binaries are licensed under PolyForm Noncommercial 1.0.0
      (#{opt_prefix}/LICENSE-server.md).  Commercial use needs a commercial
      license from AlgoX2: https://algox2.com/contact
    EOS
  end

  test do
    system bin/"x2sup", "-sig"
  end
end
