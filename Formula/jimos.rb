# Written by tools/brew_formula.py in github.com/Spittal/JimOS at each release: edit that, not this.
class Jimos < Formula
  desc "SDK for JimOS modules: build, test, play and publish them"
  homepage "https://jimos.biz"
  version "0.2.3"
  # JimOS is MIT; the bfin-elf toolchain it carries is GPL-3.0 (its source is attached to each release)
  license all_of: ["MIT", "GPL-3.0-or-later"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Spittal/JimOS/releases/download/v0.2.3/jimos-sdk-0.2.3-macos-arm64.tar.gz"
      sha256 "3dde9cbfa10f58402424d81cd7744d8aae865d0344b5511d17c36fadd88feadb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Spittal/JimOS/releases/download/v0.2.3/jimos-sdk-0.2.3-linux-x64.tar.gz"
      sha256 "5883477705791dda5623788f60ea4770320aaeb79808377560e2066c62de4e40"
    end
    on_arm do
      url "https://github.com/Spittal/JimOS/releases/download/v0.2.3/jimos-sdk-0.2.3-linux-arm64.tar.gz"
      sha256 "64568d938bb1f65514b32ee982e458a664eafe9b8e6d9aaf43eff711d8bba248"
    end
  end

  uses_from_macos "python"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/jimos"
  end

  test do
    assert_match "jimos 0.2.3", shell_output("#{bin}/jimos --version")
    system bin/"jimos", "module", "new", "hello", testpath/"hello", "--namespace", "com.example"
    system bin/"jimos", "module", "build", testpath/"hello"
  end
end
