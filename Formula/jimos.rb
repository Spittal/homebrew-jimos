# Written by tools/brew_formula.py in github.com/Spittal/JimOS at each release: edit that, not this.
class Jimos < Formula
  desc "SDK for JimOS modules: build, test, play and publish them"
  homepage "https://jimos.biz"
  version "0.2.2"
  # JimOS is MIT; the bfin-elf toolchain it carries is GPL-3.0 (its source is attached to each release)
  license all_of: ["MIT", "GPL-3.0-or-later"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Spittal/JimOS/releases/download/v0.2.2/jimos-sdk-0.2.2-macos-arm64.tar.gz"
      sha256 "1d6573af3b50bc84581b68bdb48941a577f7de27cebd779df67e2373ed9f96fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Spittal/JimOS/releases/download/v0.2.2/jimos-sdk-0.2.2-linux-x64.tar.gz"
      sha256 "de6de0700c543783710bfc4ea05ef4fa854c7d94b713c5242659f5a5721f4aa1"
    end
    on_arm do
      url "https://github.com/Spittal/JimOS/releases/download/v0.2.2/jimos-sdk-0.2.2-linux-arm64.tar.gz"
      sha256 "8674abbd25c964097c436f34225b838b9ec9da5762e8e3f24816ae65728cd884"
    end
  end

  uses_from_macos "python"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/jimos"
  end

  test do
    assert_match "jimos 0.2.2", shell_output("#{bin}/jimos --version")
    system bin/"jimos", "module", "new", "hello", testpath/"hello", "--namespace", "com.example"
    system bin/"jimos", "module", "build", testpath/"hello"
  end
end
