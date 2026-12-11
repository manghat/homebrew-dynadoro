cask "tempo" do
  version "2.6"
  sha256 "d35d8aadcaa60a4d8e4e49a11b8eb7d4a2505535eeee9592a0bfca7b5bb164a7"
  url "https://github.com/manghat/tempo/releases/download/v#{version}/Tempo.zip"
  name "Tempo"
  desc "Timer you drive with plain text: write your day, it runs itself"
  homepage "https://tempo-xi-livid.vercel.app"
  depends_on macos: ">= :ventura"
  auto_updates true
  app "Tempo.app"
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Tempo.app"]
  end
  uninstall quit: "app.tempo.timer"
  zap trash: "~/Library/Application Support/Tempo"
end
