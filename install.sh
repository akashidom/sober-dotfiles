echo "[*   ] Copying config file to Sober"
cp -v $PWD/config.json $HOME/.var/app/org.vinegarhq.Sober/config/sober/config.json

echo "[**  ] Switching Sober audio backend to use Pipewire"
flatpak override -v --user --filesystem=xdg-run/pipewire-0 --env=SDL_AUDIO_DRIVER=pipewire org.vinegarhq.Sober

echo "[*** ] Switching Sober video backend to use wayland"
flatpak override -v --user --socket=wayland --nosocket=x11 org.vinegarhq.Sober

echo "[****] Configuring mime type for Sober"
xdg-mime default org.vinegarhq.Sober.desktop x-scheme-handler/roblox-player

echo "[####] Done~"


