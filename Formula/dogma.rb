class Dogma < Formula
  desc "Bridges secrets from vault backends and infrastructure outputs into sops-encrypted files deployed to NixOS machines"
  homepage "https://github.com/x71c9/dogma"
  version "3.5.0"
  url "https://github.com/x71c9/dogma/releases/download/v3.5.0/dogma-x86_64-apple-darwin.tar.gz"
  sha256 "7ac5c02b693906dc00eda9b8c6be96bfc4a2f128765d82d19f775e8de6cdfc26"

  if Hardware::CPU.arm?
    url "https://github.com/x71c9/dogma/releases/download/v3.5.0/dogma-aarch64-apple-darwin.tar.gz"
    sha256 "baca47edd459e90f2d25a8a5cbaa218c63cef12ff0a8418d5fa8655bb29188a5"
  end

  def install
    bin.install "dogma"
    generate_completions_from_executable(bin/"dogma", "completions")
  end

  test do
    system "#{bin}/dogma", "--version"
  end
end
