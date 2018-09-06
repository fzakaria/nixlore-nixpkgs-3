From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.8.2 -> 6.9.0
Date: Thu, 06 Sep 2018 23:17:38 +0000
Message-ID: <46228.c419271767@nixpkgs.nixlore.dev>
In-Reply-To: <46228@nixpkgs.nixlore.dev>
References: <46228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46228#issuecomment-419271767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46228&attempt_id=05971947-f5bc-4fda-80ad-005b9b988610)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0/share/onig/README.md
-- Installing: /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0
shrinking /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0/lib/libonig.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0/lib
patching script interpreter paths in /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0
checking for references to /build in /nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0...
/nix/store/d8m2jafpjk2xi4qqjixdw5rx5r3g1n0v-onig-6.9.0
```
