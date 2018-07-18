From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diffoscope: 98 -> 99
Date: Wed, 18 Jul 2018 21:35:12 +0000
Message-ID: <43769.c406081823@nixpkgs.nixlore.dev>
In-Reply-To: <43769@nixpkgs.nixlore.dev>
References: <43769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43769#issuecomment-406081823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43769&attempt_id=9a879658-4486-4298-8fb9-0b2834060b75)

Attempted: diffoscope

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99
gzipping man pages under /nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99/lib  /nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99/bin
patching script interpreter paths in /nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99
checking for references to /build in /nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99...
wrapping `/nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99/bin/diffoscope'...
/nix/store/s4h3969y5f4mkl6fw0fz2f0b5wakmk5l-diffoscope-99
```
