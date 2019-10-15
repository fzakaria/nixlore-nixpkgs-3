From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20190919 -> 20191009
Date: Tue, 15 Oct 2019 17:54:33 +0000
Message-ID: <71173.c542331353@nixpkgs.nixlore.dev>
In-Reply-To: <71173@nixpkgs.nixlore.dev>
References: <71173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71173#issuecomment-542331353
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 71173` [1](https://github.com/Mic92/nix-review)

  4 package failed to build:
- deepin.dde-control-center
  - deepin.dde-file-manager
  - deepin.deepin-mutter
  - deepin.deepin-wm

  8 package were build:
- deepin.dde-daemon
  - deepin.dde-dock
  - deepin.dde-launcher
  - deepin.dde-session-ui
  - deepin.deepin-desktop-schemas
  - deepin.deepin-icon-theme
  - deepin.deepin-metacity
  - papirus-icon-theme

---
deepin.dde-control-center / deepin.dde-file-manager / deepin.deepin-mutter / deepin.deepin-wm
are already failing on Hydra
