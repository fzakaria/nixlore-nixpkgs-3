From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 18:26:20 +0000
Message-ID: <45967.c418173610@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418173610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45967&attempt_id=e0599544-10e2-400b-a331-20bfb41a6465)

Attempted: valadoc, SkypeExport, amule, imgcat, photoflow, sayonara, xfce4-13.xfce4-mixer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0
shrinking /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0/bin/xfce4-mixer
shrinking /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0/lib/xfce4/panel/plugins/libmixer.so
gzipping man pages under /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0/lib  /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0/bin
patching script interpreter paths in /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0
checking for references to /build in /nix/store/d34jwy7cp464cl569b4fls5pbf9gk2l3-xfce4-mixer-4.11.0...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
