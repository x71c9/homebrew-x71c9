class Tempesta < Formula
  desc "The fastest and lightest bookmark manager CLI written in Rust"
  homepage "https://github.com/x71c9/tempesta"
  version "0.5.2"
  url "https://github.com/x71c9/tempesta/releases/download/v0.5.2/tempesta-x86_64-apple-darwin.tar.gz"
  sha256 "2be9c1e1a9fd162850c95c5a49eee6c4423351f05818d4d5ba7ec450237f1172"

  if Hardware::CPU.arm?
    url "https://github.com/x71c9/tempesta/releases/download/v0.5.2/tempesta-aarch64-apple-darwin.tar.gz"
    sha256 "32427b78f94ca7a5d55e24b4ae52c0fe656871396a74612cbfc921d4b191187b"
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
