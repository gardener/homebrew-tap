# typed: true
# frozen_string_literal: true

# GardenctlV2 is a formula for installing Gardenctl-v2
class GardenctlV2 < Formula
  desc "Command-line tool for managing Gardener clusters"
  homepage "https://gardener.cloud"
  version "2.20.0"

  depends_on "gardener/tap/gardenlogin"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/gardener/gardenctl-v2/releases/download/v2.20.0/gardenctl_v2_darwin_arm64"
      sha256 "e65e7ee0e5fd04e3adbedbc517c86eed69cdb8fb159945f8f211d9f68597fc31"
    else
      url "https://github.com/gardener/gardenctl-v2/releases/download/v2.20.0/gardenctl_v2_darwin_amd64"
      sha256 "12a3425d5a3711512e3b89764aedaf7b91dc0d5338809c0940f8870eb9198685"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/gardener/gardenctl-v2/releases/download/v2.20.0/gardenctl_v2_linux_arm64"
      sha256 "f880e710841a71c289745e98934045c6b4d6a95b7f525019e8497db951b069bc"
    else
      url "https://github.com/gardener/gardenctl-v2/releases/download/v2.20.0/gardenctl_v2_linux_amd64"
      sha256 "871e9fe7667cc53a0e403c817edd0fa119168f1ec12bee5b54a622a49c0ad7a1"
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install stable.url.split("/")[-1] => "gardenctl"
  end

  def caveats
    <<~EOS
      [HINT]
      Consider adding the gardenctl startup script to your shell profile.
      It contains various tweaks, such as setting environment variables,
      loading completions, and adding some helpful aliases or functions.
      Run `gardenctl rc --help` for more information.
    EOS
  end

  test do
    system "#{bin}/gardenctl", "version"
  end
end
