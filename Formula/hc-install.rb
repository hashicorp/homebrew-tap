# Copyright IBM Corp. 2020, 2026
# SPDX-License-Identifier: MPL-2.0

class HcInstall < Formula
  desc "hc-install CLI"
  homepage "https://github.com/hashicorp/hc-install"
  version "0.10.1"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.hashicorp.com/hc-install/0.10.1/hc-install_0.10.1_darwin_amd64.zip"
    sha256 "e9dc5f1895426adc6290f3dfcc5ad0a02382ccb655a407e06b9474ea11962343"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.hashicorp.com/hc-install/0.10.1/hc-install_0.10.1_darwin_arm64.zip"
    sha256 "d5c468b5fecff3c7cc04b9a790b4f7aed012654736ff06b12f35890de50a0a90"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.hashicorp.com/hc-install/0.10.1/hc-install_0.10.1_linux_amd64.zip"
    sha256 "43d1ceb80811132970ad93c81a4279437f94aa6055f2822826949893ead80106"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://releases.hashicorp.com/hc-install/0.10.1/hc-install_0.10.1_linux_arm.zip"
    sha256 "1aaee86a0a80f34a432a4fa872fc9598855ba7246662c5778002b0b2edd9392e"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.hashicorp.com/hc-install/0.10.1/hc-install_0.10.1_linux_arm64.zip"
    sha256 "832723619cd5f5b58b176c400f7f3f505a35212757312a35e9addc0963aeffcf"
  end

  conflicts_with "hc-install"

  def install
    bin.install "hc-install"

    # The binary completes itself when invoked with COMP_LINE set, rather than
    # emitting a script, so these mirror what -autocomplete-install writes to rc files.
    (bash_completion/"hc-install").write "complete -C #{opt_bin}/hc-install hc-install\n"
    (zsh_completion/"_hc-install").write <<~EOS
      #compdef hc-install
      local -a matches
      matches=( ${(f)"$(COMP_LINE="$words" COMP_POINT=$(( 1 + ${#${(j. .)words[1,CURRENT-1]}} + $#PREFIX )) #{opt_bin}/hc-install)"} )
      compadd -Q -S '' -a matches
    EOS
    (fish_completion/"hc-install.fish").write <<~EOS
      function __complete_hc-install
          set -lx COMP_LINE (commandline -cp)
          test -z (commandline -ct)
          and set COMP_LINE "$COMP_LINE "
          #{opt_bin}/hc-install
      end
      complete -f -c hc-install -a "(__complete_hc-install)"
    EOS
  end

  test do
    system "#{bin}/hc-install --version"
  end
end
