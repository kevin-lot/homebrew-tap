cask "gitkree" do
  version "0.91.2"
  sha256 "9210096cdf609239e6f1319d6876204be534f69bfdf9ffaab7a0e7ce229581e2"

  url "https://github.com/kevin-lot/gitkree/releases/download/v#{version}/gitkree-#{version}-macos-arm64.zip"
  name "Gitkree"
  desc "Shows the git history of more than one project, with their worktrees"
  homepage "https://github.com/kevin-lot/gitkree"

  depends_on arch: :arm64
  depends_on :macos

  app "Gitkree.app"

  # The app has no signature from Apple: with the quarantine, macOS refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Gitkree.app"]
  end

  zap trash: "~/Library/Application Support/me.kevinlot.gitkree"
end
