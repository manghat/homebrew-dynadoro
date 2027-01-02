cask "dynadoro" do
  version "2.18"
  sha256 "74c927fad7c5909f35da0d91af3297ec2d1c58d384bd1db212d98bb35d68d56d"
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
