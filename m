From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.6.8 -> 1.7.990
Date: Wed, 21 Mar 2018 03:41:12 +0000
Message-ID: <37514.c374826508@nixpkgs.nixlore.dev>
In-Reply-To: <37514@nixpkgs.nixlore.dev>
References: <37514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37514#issuecomment-374826508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37514&attempt_id=f70997e8-6273-4a45-8267-496ee4bce7ce)

Attempted: modemmanager

Partial log (click to expand)
```
shrinking /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/lib/ModemManager/libmm-plugin-generic.so
shrinking /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/lib/libmm-glib.so.0.3.0
shrinking /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/bin/mmcli
gzipping man pages under /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/lib  /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/bin  /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/sbin
patching script interpreter paths in /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990
checking for references to /build in /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990...
moving /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/sbin/* to /nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990/bin
/nix/store/5z6p82qys1ry3pyy41iwfq4m6dd8pirz-ModemManager-1.7.990
```
