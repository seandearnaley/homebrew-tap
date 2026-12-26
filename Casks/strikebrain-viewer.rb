cask "strikebrain-viewer" do
  version "0.17.0"
  sha256 "f03d194b00222c3d868971193e2a7e9eda1715185d4c45af6cf5161959f182d1"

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
