From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.2 -> 1.20.3
Date: Tue, 19 Jun 2018 12:11:47 +0000
Message-ID: <42226.c398376863@nixpkgs.nixlore.dev>
In-Reply-To: <42226@nixpkgs.nixlore.dev>
References: <42226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42226#issuecomment-398376863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42226&attempt_id=f591dbf0-a33d-4409-a697-7c9e27da92d7)

Attempted: mate.mate-control-center

Partial log (click to expand)
```
shrinking /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/lib/window-manager-settings/libmarco.so
shrinking /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/lib/libmate-slab.so.0.0.0
shrinking /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/lib/libmate-window-settings.so.1.0.0
shrinking /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/sbin/mate-display-properties-install-systemwide
gzipping man pages under /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/lib  /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/bin  /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/sbin
patching script interpreter paths in /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3
checking for references to /build in /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3...
moving /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/sbin/* to /nix/store/7mcfmmjj06y5wwhvsi79qgbj1by04aap-mate-control-center-1.20.3/bin
```
