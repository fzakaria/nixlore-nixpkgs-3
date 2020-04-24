From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: 6.1.2 -> 6.2.0
Date: Fri, 24 Apr 2020 01:25:57 +0000
Message-ID: <84771.r399581652@nixpkgs.nixlore.dev>
In-Reply-To: <84771@nixpkgs.nixlore.dev>
References: <84771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84771#pullrequestreview-399581652
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Changes look reasonable
- Reverse dependencies build (`nix-build -A kodi-gbm -A waybar -A kodiPlugins.joystick -A kodiPlugins.kodi -A mkvtoolnix-cli -A kodiPlugins.pvr-iptvsimple -A kodiPlain -A kodiPlugins.inputstream-adaptive -A fmt -A kodi-wayland -A kodiPlainWayland -A kodiPlugins.pvr-hts -A kodi -A kodiPlugins.kodi-platform -A mkvtoolnix -A kodiGBM -A kodiPlugins.pvr-hdhomerun -A kodiPlugins.steam-controller -A kodiPlugins.vfs-sftp -A kodiPlugins.vfs-libarchive`) so nothing probably depends on the newly deprecated API: `FMT_DEPRECATED_INCLUDE_OS`.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
