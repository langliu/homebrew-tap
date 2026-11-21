cask "llmeter" do
  version "0.1.10"
  sha256 "28977fc3442bae485b1658f1d568f4b14fb589b391f058426999a0f5840dbe7d"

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
