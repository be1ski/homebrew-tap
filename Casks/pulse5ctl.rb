cask "pulse5ctl" do
  version "1.14.3"
  sha256 "39ad216aa44fbf70de25dcc9b9b695172e5a60b35f5b133d2c86251bc4bfe9a9"

  url "https://github.com/be1ski/pulse5ctl/releases/download/v#{version}/pulse5ctl-v#{version}.zip"
  name "pulse5ctl"
  desc "Pulse 5 speaker controller — macOS menu bar app"
  homepage "https://github.com/be1ski/pulse5ctl"

  depends_on macos: :ventura

  app "pulse5ctl.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/pulse5ctl.app"],
                          writable_paths: ["pulse5ctl.app"], writable_base: :appdir
  end

  zap trash: [
    "~/Library/Preferences/space.be1ski.pulse5ctl.plist",
  ]
end
