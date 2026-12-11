cask "dynadoro" do
  version "2.7"
  sha256 "09c7ec70c8e48add81fd1f6edc81b76341a94c6764e742b0d90d17bd38e2686a"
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
