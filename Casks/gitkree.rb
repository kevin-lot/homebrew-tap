cask "gitkree" do
  version "0.86.3"
  sha256 "205891136747c0be3f8e55f1ffcf686dc77de2bdcf4d6f05c2f589dbab3e6cf9"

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
