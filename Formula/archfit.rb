class Archfit < Formula
  desc "Architecture-fitness checks for AI agents and CI"
  homepage "https://github.com/coupling-dev/archfit"
  version "0.10.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-arm64"
      sha256 "233bda09faf9a4ae980b45eb88fe87c016f0115258e61fe58ab923eaa515d0c9"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-darwin-amd64"
      sha256 "33cc6fd92bc1315392b5d9f61f90d8e0c8f09e7763ebbfd9a7fb8d3c86dc52ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-arm64"
      sha256 "b51ee8e25ae309359e0e4f01ace21de8363013d2dc8a02d47be7f80eea8b214d"
    else
      url "https://github.com/coupling-dev/archfit/releases/download/v#{version}/archfit-v#{version}-linux-amd64"
      sha256 "8ab3081f7e872292f55d592da0fe49d54170d37f4e4bfd8ec4a54454bc1e8ba3"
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
