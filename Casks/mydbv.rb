# version·sha256은 Release를 게시하면 .github/workflows/update-casks.yml이 고친다.
# 첫 Release를 게시하기 전의 sha256은 자리 표시용이다
cask "mydbv" do
  version "0.10.0"
  sha256 "8d81eff218e67ad11e45b1922c7590ff10da505e681caf25680045c205991723"

  url "https://github.com/my-dbv/homebrew-mydbv/releases/download/app-v#{version}/MyDbv.dmg"
  name "MyDbv"
  desc "Design MySQL and PostgreSQL schemas as diagrams, kept in Git"
  homepage "https://github.com/my-dbv/homebrew-mydbv"

  # 앱 Release 태그(app-v…)만 고른다
  livecheck do
    url :url
    regex(/^app-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # 앱이 Tauri updater로 스스로 업데이트한다. brew upgrade는 --greedy일 때만 바꾼다
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MyDbv.app"
  # 명령줄 도구는 앱 안의 것을 연결한다. 공증된 앱 묶음 안에 있어 따로 격리되지 않고,
  # 앱과 늘 같은 버전이다
  binary "#{appdir}/MyDbv.app/Contents/Helpers/mydbv"

  uninstall quit: "io.myiam.apps.mydbv"

  # 앱 데이터(최근 파일, 창 자리, 이 Mac의 접속, 복구 사본)와 캐시. 모델 파일(.mydbv)은 건드리지 않는다
  zap trash: [
    "~/Library/Application Support/io.myiam.apps.mydbv",
    "~/Library/Caches/io.myiam.apps.mydbv",
    "~/Library/Preferences/io.myiam.apps.mydbv.plist",
    "~/Library/Saved Application State/io.myiam.apps.mydbv.savedState",
    "~/Library/WebKit/io.myiam.apps.mydbv",
  ]
end
