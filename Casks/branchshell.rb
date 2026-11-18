cask "branchshell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.0"
  sha256 arm:   "2578941e952766da45a456db32ebb93825030efc68b90c40498d7dd50cd2eca4",
         intel: "85221d9b1a9aecb48f9bcf31215ee2136421e55a270efe70963b2790d01db5af"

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
