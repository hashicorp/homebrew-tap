# Copyright IBM Corp. 2020, 2026
# SPDX-License-Identifier: MPL-2.0

cask "hashicorp-boundary-desktop" do
  version "2.7.1"

  on_macos do
    sha256 "7c6128da2dd8512724b64c4bb2b131b788d63a0cef1d20bb08c3d8e1b0ab5c2b"

    url "https://releases.hashicorp.com/boundary-desktop/#{version}/boundary-desktop_#{version}_darwin_arm64.dmg"

    app "Boundary.app"
  end

  name "Boundary Desktop"
  desc "Desktop client for Boundary"
  homepage "https://www.boundaryproject.io/"

  depends_on :macos
end
