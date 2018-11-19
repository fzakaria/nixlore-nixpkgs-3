From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.7.3 -> 2.7.4
Date: Mon, 19 Nov 2018 13:44:05 +0000
Message-ID: <50721.c439896961@nixpkgs.nixlore.dev>
In-Reply-To: <50721@nixpkgs.nixlore.dev>
References: <50721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50721#issuecomment-439896961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50721&attempt_id=e73b8b70-df42-401b-a78c-7b017798c4de)

Attempted: knot-dns

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w8872zp14g0i2620439i4r6av0x5iqxj-knot-dns-2.7.4/lib
patching script interpreter paths in /nix/store/w8872zp14g0i2620439i4r6av0x5iqxj-knot-dns-2.7.4
checking for references to /build in /nix/store/w8872zp14g0i2620439i4r6av0x5iqxj-knot-dns-2.7.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/jy3ad10as2mmvfszmqjazrc29pf1nbpl-knot-dns-2.7.4-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jy3ad10as2mmvfszmqjazrc29pf1nbpl-knot-dns-2.7.4-dev/lib
patching script interpreter paths in /nix/store/jy3ad10as2mmvfszmqjazrc29pf1nbpl-knot-dns-2.7.4-dev
checking for references to /build in /nix/store/jy3ad10as2mmvfszmqjazrc29pf1nbpl-knot-dns-2.7.4-dev...
/nix/store/mfii8243absfsk3fmrc05gylqf3jwkpd-knot-dns-2.7.4-bin
```
