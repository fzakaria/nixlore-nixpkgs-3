From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-mpv-shim: support darwin
Date: Wed, 30 Dec 2026 08:47:17 +0000
Message-ID: <604033.r6557614139@nixpkgs.nixlore.dev>
In-Reply-To: <604033@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#pullrequestreview-6557614139
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230084717.oVn15gtBc0QK6OMoOU1vIu5_pZZika4c0R-wsPiT_dY@z>

Approved.

I re-tested on aarch64-darwin and launched the package.

```
$ nix run nixpkgs#nixpkgs-review -- pr 604033
1 package built:
jellyfin-mpv-shim

$ ./results/jellyfin-mpv-shim-aarch64-darwin/bin/jellyfin-mpv-shim
[ WARNING] mpvtk_browser.ui: mpvtk browser: no servers configured; showing login
[    INFO] tray: System tray is up.

$ ls ~/Library/Application\ Support/jellyfin-mpv-shim
conf.json  fonts  input.conf  instance.lock  instance.lock.guard  mpv.conf  scripts
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
