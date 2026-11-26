cask "branchshell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.1"
  sha256 arm:   "e16dd50c069a9c465a80ec2a91c25ebb5c925eb895d6317c741b035ec0e1cc21",
         intel: "a54ddc346b24e7f48580a0bad952a6f4d4ab4a00874ef4a88002c9f554fea04f"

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
