From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffcall: 2.0 -> 2.1
Date: Tue, 27 Feb 2018 05:29:39 +0000
Message-ID: <35764.c368752361@nixpkgs.nixlore.dev>
In-Reply-To: <35764@nixpkgs.nixlore.dev>
References: <35764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35764#issuecomment-368752361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35764&attempt_id=3b9c2171-3cdd-4d35-99bf-3f6802944046)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d5m36nff5rb8q6q7is7dh18i30iwl5in-libffcall-2.1-doc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/d5m36nff5rb8q6q7is7dh18i30iwl5in-libffcall-2.1-doc
checking for references to /build in /nix/store/d5m36nff5rb8q6q7is7dh18i30iwl5in-libffcall-2.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/5dcxm2z8ksc4gv4p0l5lbvp7lyxvsgcf-libffcall-2.1-man
gzipping man pages under /nix/store/5dcxm2z8ksc4gv4p0l5lbvp7lyxvsgcf-libffcall-2.1-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5dcxm2z8ksc4gv4p0l5lbvp7lyxvsgcf-libffcall-2.1-man
checking for references to /build in /nix/store/5dcxm2z8ksc4gv4p0l5lbvp7lyxvsgcf-libffcall-2.1-man...
/nix/store/2p5v0xbni69a0kkwzdqbygy0b16jaan3-libffcall-2.1-dev
```
