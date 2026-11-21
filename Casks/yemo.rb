cask "yemo" do
  version "0.0.1"
  sha256 "a913a6126278b96e55f3e8ee9c11cb6d9ddbe0b2ccae69246828b863e98e2013"

  url "https://github.com/langliu/yemo/releases/download/v#{version}/yemo-#{version}-macos-arm64.app.zip"
  name "yemo"
  desc "Notes workbench with a glass sidebar"
  homepage "https://github.com/langliu/yemo"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "yemo.app"

  # ad-hoc 签名绕过 Gatekeeper 首次打开的隔离提示
  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/yemo.app"],
                   sudo: false
  end

  # 不碰 ~/Documents/yemo（用户的笔记数据）
  zap trash: [
    "~/Library/Saved Application State/xyz.langliu.yemo.savedState",
  ]
end
