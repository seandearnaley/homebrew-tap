cask "strikebrain-viewer" do
  version "0.15.0"
  sha256 "eb70350e8fc18d3514b02c7b9003eca0e9523a4d15df7bb67b26576c505ea0f4"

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
  depends_on macos: ">= :big_sur"

  app "Strikebrain Viewer.app"

  zap trash: [
    "~/Library/Application Support/ai.brainstrike.viewer",
    "~/Library/Caches/ai.brainstrike.viewer",
    "~/Library/Logs/ai.brainstrike.viewer",
    "~/Library/Preferences/ai.brainstrike.viewer.plist",
    "~/Library/Saved Application State/ai.brainstrike.viewer.savedState",
  ]
end
