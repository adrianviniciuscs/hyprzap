# HyprZap

Minimal WhatsApp Web client for Hyprland with transparency support.

## Requirements

- Node.js
- npm

## Install

```bash
git clone https://github.com/adrianviniciuscs/hyprzap.git
cd hyprzap
./install.sh
```

## Run

Launch from your app menu or run:

```bash
npm start
```

## Hyprland Config

Add to your Hyprland config for blur and transparency:

```conf
windowrulev2 = opacity 0.95 0.9, class:^(hyprzap)$
windowrulev2 = blur, class:^(hyprzap)$
```

## Theme

Edit `assets/theme.css` to customize the appearance.

## License

MIT
