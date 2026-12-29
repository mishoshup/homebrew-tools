cask "disktree" do
  version "1.6.0"

  on_arm do
    sha256 "97ad7bdf11d7a34ab2fe2b2be19d5bd75c553326390b3c2a92a653170624c6d1"
    url "https://github.com/tobi/disktree/releases/download/v#{version}/disktree-#{version}-aarch64-macos.zip"
  end
  on_intel do
    sha256 "c8efd6b3a628956b206480acac139e1abf272135780d74b28cbcfc806c7fca83"
    url "https://github.com/tobi/disktree/releases/download/v#{version}/disktree-#{version}-x86_64-macos.zip"
  end

  name "disktree"
  desc "Treemap for finding and removing what fills your disk"
  homepage "https://github.com/tobi/disktree"

  livecheck do
    url "https://github.com/tobi/disktree/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "disktree.app"

  # Upstream ships unsigned, unnotarized builds; Homebrew sets the quarantine
  # flag on them, so Gatekeeper would refuse the first launch of every install
  # and upgrade. Clear it here instead of asking the user to.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/disktree.app"]
  end

  caveats <<~EOS
    For accurate scans give disktree Full Disk Access in
    System Settings › Privacy & Security, then reopen the app.
  EOS
end
