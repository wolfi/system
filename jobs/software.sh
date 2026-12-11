echo -e "\e[32m[Software]\e[0m Installing apps..."

# 1Password repo
sudo rpm --import https://downloads.1password.com/linux/keys/1password.asc
sudo zypper addrepo https://downloads.1password.com/linux/rpm/stable/x86_64 1password

APPS=(
  1password
  blender
  gimp
  inkscape
  krita
  MozillaFirefox
  MozillaThunderbird
  calibre
  zathura
  zathura-plugin-pdf-poppler
  texlive-scheme-medium
)

install_zypper "${APPS[@]}"

FLATPAK_APPS=(
  ch.protonmail.protonmail-bridge
  com.github.tchx84.Flatseal
  com.spotify.Client
  com.vivaldi.Vivaldi
  io.missioncenter.MissionCenter
  org.cataclysmdda.CataclysmDDA
  org.develz.Crawl
  org.jellyfin.JellyfinDesktop
  org.signal.Signal
  org.torproject.torbrowser-launcher
)

install_flatpak "${FLATPAK_APPS[@]}"

# sesh
go install github.com/joshmedeski/sesh/v2@latest

# OpenSCAD development builds
flatpak remote-add --user --if-not-exists flathub-beta https://flathub.org/beta-repo/flathub-beta.flatpakrepo
flatpak install -y --noninteractive --user flathub-beta org.openscad.OpenSCAD

# TODO: icaclient
# ICAClient setup
# mkdir -p $HOME/.ICAClient/cache
# cp /opt/Citrix/ICAClient/config/{All_Regions,Trusted_Region,Unknown_Region,canonicalization,regions}.ini $HOME/.ICAClient/

# Copy Flatpak settings
cp ~/.dotfiles/flatpak/.local/share/flatpak/overrides/* ~/.local/share/flatpak/overrides/
