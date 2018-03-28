From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.0 -> 1.20.2
Date: Wed, 28 Mar 2018 10:03:55 +0000
Message-ID: <37980.c376832220@nixpkgs.nixlore.dev>
In-Reply-To: <37980@nixpkgs.nixlore.dev>
References: <37980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37980#issuecomment-376832220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37980&attempt_id=33487030-6ed6-4b4c-893b-05c1ac3c7d05)

Attempted: mate.mate-control-center

Partial log (click to expand)
```
shrinking /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/lib/window-manager-settings/libmarco.so
shrinking /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/lib/libmate-slab.so.0.0.0
shrinking /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/lib/libmate-window-settings.so.1.0.0
shrinking /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/sbin/mate-display-properties-install-systemwide
gzipping man pages under /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/lib  /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/bin  /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/sbin
patching script interpreter paths in /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2
checking for references to /tmp/nix-build-mate-control-center-1.20.2.drv-0 in /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2...
moving /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/sbin/* to /nix/store/f52yid5pqa60d9db85s6dp5mjkj42v95-mate-control-center-1.20.2/bin
```
