# weather

Terminal forecast for Šiauliai, or any city you name. It uses the Python standard library only, so the same file runs on Void Linux musl and on glibc.

```sh
weather
weather Vilnius
weather --imperial London
```

## Install on Void musl

```sh
sudo xbps-install -S python3
chmod +x install.sh
./install.sh
```

`~/.local/bin` is not always on `PATH`. In `~/.zshrc` or `~/.bashrc`:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

To print the forecast whenever you open a terminal, add this to `~/.zshrc`:

```sh
if [[ -o interactive && -t 1 ]]; then
  weather || true
fi
```

Bash equivalent, in `~/.bashrc`:

```sh
case $- in
  *i*) weather || true ;;
esac
```

Open a new terminal and type `weather`.

## Get it on the laptop

```sh
sudo xbps-install -S python3 git
git clone https://github.com/MrAbominable/weather.git
cd weather
./install.sh
```
