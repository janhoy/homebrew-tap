cask "screenfreeze" do
  version "0.1.0"
  sha256 "4db673aa32f1f95873d721ced2650abeaae7267f33f387245f0e38e12c41d6c5"

  url "https://github.com/janhoy/mac-screenfreeze/releases/download/v#{version}/screenfreeze-#{version}.dmg"
  name "screenfreeze"
  desc "Freeze or blank only the audience screen while presenting"
  homepage "https://github.com/janhoy/mac-screenfreeze"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "screenfreeze.app"

  uninstall quit: "com.cominvent.screenfreeze"

  zap trash: "~/Library/Application Support/screenfreeze"
end
