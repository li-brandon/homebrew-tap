cask "block" do
  version "1.0"
  sha256 "817a87699e6ce9e1900d794d891d6665601f961191ac7c3df55d0092faa1f6b3"

  url "https://github.com/li-brandon/block/releases/download/v#{version}/Block-#{version}.dmg"
  name "Block"
  desc "Menu bar app that blocks sites in the browsers you pick"
  homepage "https://github.com/li-brandon/block"

  depends_on macos: :sonoma

  app "Block.app"

  # The app is not notarized, so clear the download flag that would block its first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Block.app"],
        writable_paths: ["Block.app"],
        writable_base:  :appdir
  end

  uninstall quit: "dev.block.Block"

  zap trash: "~/Library/Preferences/dev.block.Block.plist"
end
