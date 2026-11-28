cask "branchshell" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.2"
  sha256 arm:   "3554aad9c5de953763d024e238f4f557777bd26ce19ddd23d19c00ed6f704875",
         intel: "1f7d0d24ef7dbc7b4b1e5ec53f26ada70e52d27fa6f4fa979ecc567b08b325da"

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
