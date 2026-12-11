cask "papertree" do
  desc "AI paper-reading platform: reading tree, branching questions, multi-provider AI"
  homepage "https://github.com/SORALNV/PaperTree"
  version "0.1.0"
  # Apple Silicon only for now (aarch64 build). Intel: install rustup + both
  # targets and build with `tauri build --target universal-apple-darwin`.
  url "https://github.com/SORALNV/PaperTree/releases/download/v0.1.0/PaperTree_0.1.0_aarch64.dmg"
  sha256 "97a69e153a155776975a3e88da879d658c1e75e2a305a8166479dcd479771b95"

  # The PaperTree repo is private: export a GitHub token before installing.
  #   export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)
  app "PaperTree.app"

  zap trash: [
    "~/Library/Application Support/app.papertree.desktop",
    "~/Library/Caches/app.papertree.desktop",
    "~/Library/WebKit/app.papertree.desktop",
    "~/Library/Logs/app.papertree.desktop",
  ]
end
