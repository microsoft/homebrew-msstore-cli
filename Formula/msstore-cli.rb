class MsstoreCli < Formula
    desc "Microsoft Store Command Line Tool"
    homepage "https://github.com/microsoft/msstore-cli"
    license "MIT"
    version "0.4.5"
    checksums = {
      "osx-arm64" => "99062bfefb55c92d1aa34ba64825acf5bf6ac66d3c5d28311c833c8df202dd09",
      "osx-x64" => "daa4052dfaa4154dbb78a77fb6b50bab9cbd1976135493cc3ea440abab42a600",
      "linux-arm64"  => "8bdb6d4622826b01fcf090f52a18f33fde14a2695cca518a4568cdef2dbb0553",
      "linux-x64"  => "040802f89917671d93831e80a7ed955b2e4ed40272f52e5a2fb1aa14d1efdcb2"
    }

    os = OS.mac? ? "osx" : "linux"
    arch = case Hardware::CPU.arch
    when :x86_64 then "x64"
    when :arm64 then "arm64"
    else
      raise "Unsupported arch #{Hardware::CPU.arch}"
    end

    url "https://github.com/microsoft/msstore-cli/releases/download/v#{version}/MSStoreCLI-#{os}-#{arch}.tar.gz"
    sha256 checksums["#{os}-#{arch}"]

    def install
      bin.install "msstore"
    end
end
