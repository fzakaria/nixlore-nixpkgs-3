From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.8.0 -> 0.8.1
Date: Thu, 20 Sep 2018 18:34:15 +0000
Message-ID: <47027.c423288091@nixpkgs.nixlore.dev>
In-Reply-To: <47027@nixpkgs.nixlore.dev>
References: <47027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47027#issuecomment-423288091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47027&attempt_id=23e649c5-6800-4eed-920b-4c21c057cc92)

Attempted: latte-dock

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1
shrinking /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1/lib/qt-5.11/plugins/plasma_containmentactions_lattecontextmenu.so
shrinking /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1/lib/qt-5.11/qml/org/kde/latte/liblattedockplugin.so
shrinking /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1/bin/latte-dock
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1/lib  /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1/bin
patching script interpreter paths in /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1
checking for references to /build in /nix/store/2p9xgspqymwqymncb1z1g6s7ijwpxr3b-latte-dock-0.8.1...
postPatchMkspecs
postPatchMkspecs
```
