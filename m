From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix xfce4-13.xfce4-mixer build https://hydra.nixos.org/build/80708915.
Date: Mon, 03 Sep 2018 18:19:12 +0000
Message-ID: <45971.c418172728@nixpkgs.nixlore.dev>
In-Reply-To: <45971@nixpkgs.nixlore.dev>
References: <45971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45971#issuecomment-418172728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45971&attempt_id=547a61ef-78fd-4ca3-bedb-63576eba5c58)

Attempted: xfce4-13.xfce4-mixer

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0
shrinking /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0/bin/xfce4-mixer
shrinking /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0/lib/xfce4/panel/plugins/libmixer.so
gzipping man pages under /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0/lib  /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0/bin
patching script interpreter paths in /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0
checking for references to /build in /nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/zga10gshq2bbl1yx8zb54v18n2b6cqrj-xfce4-mixer-4.11.0
```
