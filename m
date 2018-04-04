From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbursttools: Fix build
Date: Wed, 04 Apr 2018 01:57:01 +0000
Message-ID: <38412.c378455221@nixpkgs.nixlore.dev>
In-Reply-To: <38412@nixpkgs.nixlore.dev>
References: <38412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38412#issuecomment-378455221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38412&attempt_id=d5b3e797-a6e2-4bd0-8449-fc72cbf33a65)

Attempted: xbursttools

Partial log (click to expand)
```
shrinking /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26/bin/xbboot
shrinking /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26/bin/usbboot
shrinking /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26/bin/jzboot
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26/bin
mipsel-unknown-linux-gnu-strip is /nix/store/sds6qf0am8xsmmnhjlng3nc74dbydd91-mipsel-unknown-linux-gnu-binutils-2.28.1/bin/mipsel-unknown-linux-gnu-strip
stripping (with command mipsel-unknown-linux-gnu-strip and flags -S) in /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26/bin
patching script interpreter paths in /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26
checking for references to /tmp/nix-build-xburst-tools-2011-12-26.drv-0 in /nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26...
/nix/store/a2sv925zdr4nnqjrjw1mwkvbs7dw10s2-xburst-tools-2011-12-26
```
