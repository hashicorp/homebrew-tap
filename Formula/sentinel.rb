# Copyright IBM Corp. 2020, 2026
# SPDX-License-Identifier: MPL-2.0

class Sentinel < Formula
  desc "Sentinel"
  homepage "https://docs.hashicorp.com/sentinel"
  version "0.41.1"

  if OS.mac? && Hardware::CPU.intel?
    url "https://releases.hashicorp.com/sentinel/0.41.1/sentinel_0.41.1_darwin_amd64.zip"
    sha256 "d426d3b4b7b599505eaa8be2516e8fc016dbcdd9a4a51008c4b1fbf50a5b699b"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://releases.hashicorp.com/sentinel/0.41.1/sentinel_0.41.1_darwin_arm64.zip"
    sha256 "52bc7058e460d39abbb36b53f02bf5c75a847dc6f861294c962b57c95f8a47af"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://releases.hashicorp.com/sentinel/0.41.1/sentinel_0.41.1_linux_amd64.zip"
    sha256 "c8b4e94aff4b9bcf62d2ede7f8f22829337b29ed9c8f52704e9d42d43a904822"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://releases.hashicorp.com/sentinel/0.41.1/sentinel_0.41.1_linux_arm.zip"
    sha256 "42bed3f84aaef9e0b2006e3e0db6897e84c4ea4f03ceda8570c9e8784b6d8678"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://releases.hashicorp.com/sentinel/0.41.1/sentinel_0.41.1_linux_arm64.zip"
    sha256 "a2d609a59e051a57e7e335d8114a0adf035847d5a84853c4d8019407f75b5810"
  end

  conflicts_with "sentinel"

  def install
    bin.install "sentinel"
  end

  test do
    system "#{bin}/sentinel --version"
  end
end
