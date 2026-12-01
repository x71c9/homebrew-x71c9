class Tempesta < Formula
  desc "The fastest and lightest bookmark manager CLI written in Rust"
  homepage "https://github.com/x71c9/tempesta"
  version "0.5.1"
  url "https://github.com/x71c9/tempesta/releases/download/v0.5.1/tempesta-x86_64-apple-darwin.tar.gz"
  sha256 "8c7e952426036f4d4caecbb92a5f429766d38d80a4f070f45e6f610c408d78e2"

  if Hardware::CPU.arm?
    url "https://github.com/x71c9/tempesta/releases/download/v0.5.1/tempesta-aarch64-apple-darwin.tar.gz"
    sha256 "1d0cfe861e3404da859452baf278964d362675ce962bcce398cb2bbac91a06b9"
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
