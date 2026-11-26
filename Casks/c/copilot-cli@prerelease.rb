cask "copilot-cli@prerelease" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.0.117-3"
  sha256 arm:          "1c80550ea211e0b2eca3c93dedf0437cf336fd925a5f824ad8e827d2cfe17b82",
         intel:        "d792579e18e7d6b489aefa10fac6caf82b35976a641a13d2755065e02c3db3fb",
         arm64_linux:  "6c713b4922376ec97d8e44422606b0722d9a37b135a4157dde20f249e56865ae",
         x86_64_linux: "0d65828b3b405e61af0ce684a134edc93feba4d4260fdf5e46db5a01d6c10620"

  on_macos do
    depends_on macos: :ventura
  end

  url "https://github.com/github/copilot-cli/releases/download/v#{version}/copilot-#{os}-#{arch}.tar.gz"
  name "GitHub Copilot CLI"
  desc "Brings the power of Copilot coding agent directly to your terminal"
  homepage "https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "copilot-cli"

  binary "copilot"
  generate_completions_from_executable "copilot", "completion"

  zap trash: [
    "~/.copilot",
    "~/Library/Caches/copilot",
  ]
end
