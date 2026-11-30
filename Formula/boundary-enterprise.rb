# Copyright IBM Corp. 2020, 2026
# SPDX-License-Identifier: MPL-2.0

class BoundaryEnterprise < Formula
  desc "Boundary Enterprise"
  homepage "https://www.boundaryproject.io/"
  version "1.2.0+ent"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.hashicorp.com/boundary/1.2.0+ent/boundary_1.2.0+ent_darwin_amd64.zip"
    sha256 "a6788ef058b03091f9a3c722d7b30bb0588eda531a7346b194423bf70faa9eb7"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.hashicorp.com/boundary/1.2.0+ent/boundary_1.2.0+ent_darwin_arm64.zip"
    sha256 "eff556523d109779fa459add91fc016a7bccd1e476236282b5b5ffe432a50377"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.hashicorp.com/boundary/1.2.0+ent/boundary_1.2.0+ent_linux_amd64.zip"
    sha256 "509a27b6d9f711d0690af4507624760b3bcfe23f676466c94d47ee7b4ab9190e"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://releases.hashicorp.com/boundary/1.2.0+ent/boundary_1.2.0+ent_linux_arm.zip"
    sha256 "7a60b9594d690028708dcab1d942a6b3711c1af051ecde6380458be6e0912f85"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.hashicorp.com/boundary/1.2.0+ent/boundary_1.2.0+ent_linux_arm64.zip"
    sha256 "72880c8db10f8052fea516678755d82f71ec6bba4a57dd656ec94497134e117d"
  end

  conflicts_with "boundary-enterprise"

  def install
    bin.install "boundary"

    # The binary completes itself when invoked with COMP_LINE set, rather than
    # emitting a script, so these mirror what -autocomplete-install writes to rc files.
    (bash_completion/"boundary").write "complete -C #{opt_bin}/boundary boundary\n"
    (zsh_completion/"_boundary").write <<~EOS
      #compdef boundary
      local -a matches
      matches=( ${(f)"$(COMP_LINE="$words" COMP_POINT=$(( 1 + ${#${(j. .)words[1,CURRENT-1]}} + $#PREFIX )) #{opt_bin}/boundary)"} )
      compadd -Q -S '' -a matches
    EOS
    (fish_completion/"boundary.fish").write <<~EOS
      function __complete_boundary
          set -lx COMP_LINE (commandline -cp)
          test -z (commandline -ct)
          and set COMP_LINE "$COMP_LINE "
          #{opt_bin}/boundary
      end
      complete -f -c boundary -a "(__complete_boundary)"
    EOS
  end

  test do
    system "#{bin}/boundary -version"
  end
end
