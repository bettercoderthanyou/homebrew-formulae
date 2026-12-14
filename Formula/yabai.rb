class Yabai < Formula
  desc "Tiling window manager for macOS (bottlebrushes fork with macOS 27 fixes)"
  homepage "https://github.com/bottlebrushes/yabai"
  url "https://github.com/bottlebrushes/yabai/releases/download/v7.1.25-bb.2/yabai-v7.1.25-bb.2.tar.gz"
  version "7.1.25-bb.2"
  sha256 "76c21cc2e2609a501e469456c5f048a44dfe54611dc9521df7848489ac4d6a0a"
  head "https://github.com/bottlebrushes/yabai.git", branch: "master"

  depends_on macos: :big_sur

  def install
    if build.head?
      system "make", "-j1", "install"
      system "codesign", "-fs", "-", "#{buildpath}/bin/yabai"
    end

    bin.install "#{buildpath}/bin/yabai"
    (pkgshare/"examples").install "#{buildpath}/examples/yabairc"
    (pkgshare/"examples").install "#{buildpath}/examples/skhdrc"
    man1.install "#{buildpath}/doc/yabai.1"
  end

  def caveats
    <<~EOS
      Start yabai as a launchd service:
        yabai --start-service

      Release builds are signed with the same identity, so macOS keeps the
      Accessibility approval across upgrades. HEAD builds are signed ad hoc and
      need approving again after each build.
    EOS
  end

  test do
    assert_match "yabai-v", shell_output("#{bin}/yabai --version")
  end
end
