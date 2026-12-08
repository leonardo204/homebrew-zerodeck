cask "zerodeck-agent" do
  version "1.0.10"
  sha256 "8db7474de975a22bcc377ab4985b5d1fd19b03157b2ce6e0fce8642cd446871f"

  url "https://github.com/leonardo204/zerodeck/releases/download/v#{version}/zerodeck-agent-#{version}.zip"
  name "zerodeck Agent"
  desc "Menu bar agent that runs actions from the zerodeck iPad button panel"
  homepage "https://deck.zerolive.co.kr/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "zerodeck Agent.app"

  uninstall quit:       "com.leonardo204.zerodeck.agent",
            login_item: "zerodeck Agent"

  zap trash: [
    "~/Library/Application Support/zerodeck",
    "~/Library/Preferences/com.leonardo204.zerodeck.agent.plist",
  ]

  caveats <<~EOS
    zerodeck Agent는 메뉴 막대에서 실행됩니다.
    단축키, 글자 입력 버튼을 쓰려면 시스템 설정 > 개인정보 보호 및 보안 > 손쉬운 사용에서
    zerodeck Agent를 허용해 주세요.
    아이패드 연결: 메뉴 막대 아이콘 > "새 아이패드 연결"의 QR 코드를 아이패드 zerodeck 앱으로 비춥니다.
  EOS
end
