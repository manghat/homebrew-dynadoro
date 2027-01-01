cask "dynadoro" do
  version "2.11"
  sha256 "09b90811393aade5498b848294747fb9ff6829bdaecae20dd1f0c6181e01a43d"
  url "https://github.com/manghat/dynadoro/releases/download/v#{version}/Dynadoro.zip"
  name "Dynadoro"
  desc "Timer you drive with plain text: write your day, it runs itself"
  homepage "https://dynadoro.app"
  depends_on macos: ">= :ventura"
  auto_updates true
  app "Dynadoro.app"
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Dynadoro.app"]
  end
  uninstall quit: "app.tempo.timer"
  zap trash: "~/Library/Application Support/Tempo"
end
