cask "branchshell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.0"
  sha256 arm:   "3d212e92cca5c312ddebeb95e8e5879d12d76d26fe4b2d40af144871b533ee62",
         intel: "0c73617b22fb9430e359c68117c22cbe072b073966869c3efee8153b392d8b9e"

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
