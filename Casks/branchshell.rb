cask "branchshell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.2"
  sha256 arm:   "f3a1104bd1cb45f43e71d7d6467c0cb4fcb9794e2e2f1644ec02f80ff03503f6",
         intel: "ba24d0dfc0cc10f408239b10713d921250206b6c5806d614bb72434963a5524f"

  url "https://releases.branchbay.dev/branchshell/releases/#{version}/branch-shell-#{version}-macos-#{arch}.dmg"
  name "BranchShell"
  desc "SSH client and BranchBay's terminal"
  homepage "https://branchbay.dev/branchshell"

  livecheck do
    url "https://releases.branchbay.dev/branchshell/channels/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "BranchShell.app"
  binary "#{appdir}/BranchShell.app/Contents/MacOS/branch-shell", target: "branch-shell"

  zap trash: [
    "~/Library/Application Support/BranchShell",
    "~/Library/Preferences/dev.branchbay.shell.plist",
  ]
end
