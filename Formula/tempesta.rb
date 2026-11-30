class Tempesta < Formula
  desc "The fastest and lightest bookmark manager CLI written in Rust"
  homepage "https://github.com/x71c9/tempesta"
  version "0.5.0"
  url "https://github.com/x71c9/tempesta/releases/download/v0.5.0/tempesta-x86_64-apple-darwin.tar.gz"
  sha256 "b3022280c1ab105359062af0c9e35512af6adf7bb32a9276176294e090aec04f"

  if Hardware::CPU.arm?
    url "https://github.com/x71c9/tempesta/releases/download/v0.5.0/tempesta-aarch64-apple-darwin.tar.gz"
    sha256 "f4eddb5b53b7e0d1ff75bdacbab01f43a07ff6d74259bdac3622488feb421f80"
  end

  def install
    bin.install "tempesta"
    bin.install_symlink "tempesta" => "t"
    bin.install_symlink "tempesta" => "tmps"
    generate_completions_from_executable(bin/"tempesta", "completion")
    generate_completions_from_executable(bin/"tempesta", "completion", base_name: "t")
    generate_completions_from_executable(bin/"tempesta", "completion", base_name: "tmps")
  end

  test do
    system "#{bin}/tempesta", "--version"
  end
end
