cask "llmeter" do
  version "0.1.19"
  sha256 "c3c002d881707e045377ec3a9573a6d2e654feb45e6506f24c91320790afd9e1"

  url "https://github.com/langliu/llmeter/releases/download/v#{version}/LLMeter-macos-arm64.zip"
  name "LLMeter"
  desc "Local-first AI coding usage tracker"
  homepage "https://github.com/langliu/llmeter"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "LLMeter.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/LLMeter.app"]
  end

  zap trash: [
    "~/Library/Application Support/LLMeter",
    "~/Library/Saved Application State/io.github.langliu.llmeter.savedState",
  ]
end
