# typed: true
# frozen_string_literal: true

# Gardenlogin is a formula for installing Gardenlogin
class Gardenlogin < Formula
  desc "Command-line tool for authenticating with Gardener clusters"
  homepage "https://gardener.cloud"
  version "0.12.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/gardener/gardenlogin/releases/download/v0.12.0/gardenlogin_darwin_arm64"
      sha256 "94925cc49a49ff4201ea22ecc2c7dbd7617c39856159cff9b7b5d8ad9249470b"
    else
      url "https://github.com/gardener/gardenlogin/releases/download/v0.12.0/gardenlogin_darwin_amd64"
      sha256 "42e7f6c29f25733d0188356f8327d4aba8357e70a37da81636e3367188ed42db"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/gardener/gardenlogin/releases/download/v0.12.0/gardenlogin_linux_arm64"
      sha256 "e8d18ddbd111360eba82540145a5e8e1bda29cc495a4bcb2b83dfd7c2028f7f3"
    else
      url "https://github.com/gardener/gardenlogin/releases/download/v0.12.0/gardenlogin_linux_amd64"
      sha256 "e718db60ff808d66289c8d972edf5a4231c2412bd48eb2011ededda8d79cf739"
      depends_on arch: :x86_64
    end
  end

  def install
    bin.install stable.url.split("/")[-1] => "gardenlogin"
    bin.install_symlink bin/"gardenlogin" => "kubectl-gardenlogin"
  end

  def caveats
    <<~EOS
      If you are using an OIDC kubeconfig, you may need to install 'kubelogin'.
      You can install it manually by running:
        brew install int128/kubelogin/kubelogin
    EOS
  end

  test do
    system "#{bin}/gardenlogin", "version"
    system "#{bin}/kubectl-gardenlogin", "version"
  end
end
