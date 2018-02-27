From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: 5.4.0 -> 5.6.0
Date: Tue, 27 Feb 2018 02:47:42 +0000
Message-ID: <35703.c368728440@nixpkgs.nixlore.dev>
In-Reply-To: <35703@nixpkgs.nixlore.dev>
References: <35703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35703#issuecomment-368728440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35703&attempt_id=4242fd0b-73b3-4dc1-9c44-9fb5853a71f6)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0
shrinking /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0/bin/tidy
shrinking /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0/lib/libtidy.so.5.6.0
gzipping man pages under /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0/lib  /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0/bin
patching script interpreter paths in /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0
checking for references to /build in /nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0...
/nix/store/blj80qr2njnab6ipmw05cxikk6ivqsnk-html-tidy-5.6.0
```
