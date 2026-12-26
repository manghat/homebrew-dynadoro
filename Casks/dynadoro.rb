cask "dynadoro" do
  version "2.8"
  sha256 "d7842e7c3e0517dc37f09806cceeab968f0d3fce27c618beebcaaf96884ee0dd"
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
