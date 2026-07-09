cask "zed-personal" do
  version :latest
  sha256 :no_check

  url "https://github.com/fred01/zed/releases/latest/download/Zed-aarch64.dmg"
  name "Zed (personal fork)"
  desc "Personal Zed fork: silent reload on disk change, auto-close of deleted files"
  homepage "https://github.com/fred01/zed"

  # Ad-hoc signed build. Install with `--no-quarantine` or Gatekeeper will block it.
  app "Zed Dev.app"
  binary "#{appdir}/Zed Dev.app/Contents/MacOS/cli", target: "zed-personal"

  zap trash: [
    "~/Library/Application Support/Zed Dev",
    "~/Library/Caches/dev.zed.Zed-Dev",
    "~/Library/Logs/Zed Dev",
    "~/Library/Preferences/dev.zed.Zed-Dev.plist",
    "~/Library/Saved Application State/dev.zed.Zed-Dev.savedState",
  ]
end
