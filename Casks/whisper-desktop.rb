cask "whisper-desktop" do
    version "0.3.0"
    sha256 "b71a200d4a7d2f9b556dc4b61665a414ccc16b8a7e1af58499522e3466e2cc51"

    url "https://github.com/Athesto/whisper-desktop/releases/download/v#{version}/Whisper-Desktop-macOS-arm64.dmg"
    name "Whisper Desktop"
    desc "Local video and audio transcription with speaker identification"
    homepage "https://athesto.github.io/whisper-desktop/"

    livecheck do
        url :url
        strategy :github_latest
    end

    depends_on arch: :arm64

    app "Whisper-Desktop.app"
    binary "#{appdir}/Whisper-Desktop.app/Contents/MacOS/Whisper-Desktop", target: "whisper-desktop"

    zap trash: [
        "~/Library/Caches/io.github.athesto.whisper-desktop",
        "~/Library/Preferences/io.github.athesto.whisper-desktop.plist",
        "~/Library/Saved Application State/io.github.athesto.whisper-desktop.savedState",
        "~/Library/WebKit/io.github.athesto.whisper-desktop",
    ]

    caveats <<~EOS
        Whisper Desktop is not signed with an Apple Developer certificate.
        If macOS blocks opening it, either install with:
          brew install --cask --no-quarantine Athesto/tap/whisper-desktop
        or remove quarantine after installation:
          xattr -dr com.apple.quarantine "/Applications/Whisper-Desktop.app"
    EOS
