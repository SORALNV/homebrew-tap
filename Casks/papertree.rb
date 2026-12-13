cask "papertree" do
  desc "AI paper-reading platform: reading tree, branching questions, multi-provider AI"
  homepage "https://github.com/SORALNV/PaperTree"
  version "0.1.7"
  # Apple Silicon only for now (aarch64 build). Intel: install rustup + both
  # targets and build with `tauri build --target universal-apple-darwin`.
  url "https://github.com/SORALNV/PaperTree/releases/download/v0.1.7/PaperTree_0.1.7_aarch64.dmg"
  sha256 "110f4a0f3e147bb6cbf01c4daf5857ba48ec9c8cc2bd17452233fb2603d8b7b6"

  # NOTE: PaperTree releases are private-repo assets. GitHub refuses token
  # authentication on direct download URLs, so `brew install` fails with 404
  # while the repository stays private. Private-repo install path (works):
  #   gh release download v0.1.1 -R SORALNV/PaperTree -p '*aarch64.dmg' -D ~/Downloads --clobber
  # Once the repository is made public, this cask installs/updates normally.
  app "PaperTree.app"

  zap trash: [
    "~/Library/Application Support/app.papertree.desktop",
    "~/Library/Caches/app.papertree.desktop",
    "~/Library/WebKit/app.papertree.desktop",
    "~/Library/Logs/app.papertree.desktop",
  ]
end
