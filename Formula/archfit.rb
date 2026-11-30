class Archfit < Formula
  desc "Architecture-fitness checks for AI agents and CI"
  homepage "https://github.com/coupling-dev/archfit"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-arm64"
      sha256 "eaa96ad608433ad62b39da0e2ecbdb7f7c813ff0ca362b10a6c998a37592f630"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-amd64"
      sha256 "3f5b532282eb259ee73e1f91ef1f51186abe3ae65732f0c41e3dec15e9d58281"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-arm64"
      sha256 "b9891d04b4a65edad0b850c9b4480b52ee995093aec8f7446d6c1fc834207530"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-amd64"
      sha256 "5f6d5f3135356f9c5a024cdbe92ddbc5e2c16c46e6b5568945c8983c548a6d41"
    end
  end

  def install
    binary_name = if OS.mac?
      Hardware::CPU.arm? ? "archfit-v#{version}-darwin-arm64" : "archfit-v#{version}-darwin-amd64"
    else
      Hardware::CPU.arm? ? "archfit-v#{version}-linux-arm64" : "archfit-v#{version}-linux-amd64"
    end

    bin.install binary_name => "archfit"
  end

  test do
    assert_match "archfit version", shell_output("#{bin}/archfit --version")
  end
end
