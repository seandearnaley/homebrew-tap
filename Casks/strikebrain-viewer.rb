cask "strikebrain-viewer" do
  version "0.20.1"
  sha256 "6c1769c458826c8cce0ee20099750e799cf7eb14ed8d940892881c007cb9eee9"

  url "https://github.com/seandearnaley/strikebrain-viewer/releases/download/v#{version}/Strikebrain-Viewer-#{version}-macos-arm64.dmg"
  name "Strikebrain Viewer"
  desc "Quick Look for whole folders: images, audio, video, PDFs, text and Mermaid"
  homepage "https://github.com/seandearnaley/strikebrain-viewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Strikebrain Viewer.app"

  zap trash: [
    "~/Library/Application Support/ai.brainstrike.viewer",
    "~/Library/Caches/ai.brainstrike.viewer",
    "~/Library/Logs/ai.brainstrike.viewer",
    "~/Library/Preferences/ai.brainstrike.viewer.plist",
    "~/Library/Saved Application State/ai.brainstrike.viewer.savedState",
  ]
end
