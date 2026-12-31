cask "gitkree" do
  version "0.92.0"
  sha256 "7a6711c83b3bb244d2bf43d13104f43bb352a8e23f28eb3cb80c1f78e4bec9f7"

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
