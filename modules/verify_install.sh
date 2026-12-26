#1/bin/zsh

source $PWD/utils/log.sh

PACKAGES_TO_CHECK=(
    bun
    uv
    codium-insiders
    protonvpn
    helium-browser-beta-bin
    nextdns
    spotify-adblock
    jq
    wl-clipboard
    unzip
    ABDownloadManager
    telegram-desktop
    signal-desktop-beta
)

verify_install() {

    for pkg in ${PACKAGES_TO_CHECK[@]}; do
        # Format: [Command] && [Do this on success] || [Do this on failure]
        command -v "$pkg" &>/dev/null && echo "✅ $pkg installed" || echo "❌ $pkg installation failed"
    done

}
