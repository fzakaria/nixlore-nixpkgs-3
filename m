From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cosmic: remove stale dependencies
Date: Mon, 14 Dec 2026 19:08:31 +0000
Message-ID: <602412.c7710704415@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412#issuecomment-7710704415
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214190831.icPoNfXs8hRyiq8QA_IUJntjSYd3hHG4G_cykYP07s0@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602412 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin`
Commit: `76d0883d88fb4c757c3409dd013fe762fbbc0a40`

---
### `x86_64-linux`

  ✅ 3 tests built:

- nixosTests.cosmic
- nixosTests.cosmic-noxwayland
- nixosTests.cosmic-autologin

  ✅ 47 packages built:

- cosmic-applets
- cosmic-app-library
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-minimon
- cosmic-bg
- cosmic-edit
- cosmic-design-demo
- cosmic-ext-applet-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-ext-applet-privacy-indicator
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-comp
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-mare-player
- cosmic-osk
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-notifications
- cosmic-screenshot
- cosmic-settings
- cosmic-monitor
- cosmic-sound-theme
- cosmic-ext-applet-caffeine
- cosmic-term
- cosmic-viewer
- cosmic-workspaces-epoch
- cosmic-greeter
- cosmic-store
- cosmic-osd
- libcosmicAppHook
- miro
- forecast
- cosmic-ext-applet-weather
- examine
- cosmic-reader
- oboete
- quick-webapps
- tasks
- xdg-desktop-portal-cosmic
- android-mic
- cosmic-settings-daemon
- enroll

Tested *most* binaries manually, not all, started the nixos test interactively.
