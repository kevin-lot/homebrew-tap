cask "gitkree" do
  version "0.85.0"
  sha256 "c169478abba58ccd2d33932e43f2d4ac7092f2be2cafa3da7f9e2e586643cd78"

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
