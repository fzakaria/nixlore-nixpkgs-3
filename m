From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 21:36:14 +0000
Message-ID: <45764.c417114043@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417114043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=9d03ca18-c539-45ca-ade6-0d6dc5d0dc2b)

Attempted: pango

Partial log (click to expand)
```
shrinking /nix/store/yr8is0lk74dpsqp2vl7640qxzihxa803-pango-1.42.4/lib/libpango-1.0.so.0.4200.3
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yr8is0lk74dpsqp2vl7640qxzihxa803-pango-1.42.4/lib  /nix/store/yr8is0lk74dpsqp2vl7640qxzihxa803-pango-1.42.4/libexec
patching script interpreter paths in /nix/store/yr8is0lk74dpsqp2vl7640qxzihxa803-pango-1.42.4
checking for references to /build in /nix/store/yr8is0lk74dpsqp2vl7640qxzihxa803-pango-1.42.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/xjs19y5yhyfv2ad3cvjjwdi62hvpw51s-pango-1.42.4-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xjs19y5yhyfv2ad3cvjjwdi62hvpw51s-pango-1.42.4-devdoc
checking for references to /build in /nix/store/xjs19y5yhyfv2ad3cvjjwdi62hvpw51s-pango-1.42.4-devdoc...
/nix/store/j426sxx63xhyrczws1kr8882y5lga30v-pango-1.42.4-bin
```
