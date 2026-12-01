cask "vibits" do
  version "1.8.1"
  sha256 "76ddb9cc680d7a5f06c7dca3373fb3bca4db65dd8261773d5c57001e4a41b796"

  url "https://github.com/be1ski/vibits/releases/download/v#{version}/Vibits-#{version}.dmg"
  name "Vibits"
  desc "Habit tracker powered by Memos"
  homepage "https://be1ski.github.io/vibits/"

  depends_on macos: :ventura

  app "Vibits.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Vibits.app"],
                          writable_paths: ["Vibits.app"], writable_base: :appdir
  end

  zap trash: [
    "~/Library/Application Support/Vibits",
    "~/Library/Preferences/space.be1ski.vibits.plist",
  ]
end
