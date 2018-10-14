From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Sun, 14 Oct 2018 14:59:34 +0000
Message-ID: <48414.c429633237@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-429633237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=1d75bddc-97c9-4358-9177-3300271f569a)

Attempted: libowfat

Partial log (click to expand)
```
install -m 644 libowfat.a /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32/lib
post-installation fixup
moving /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32/man to /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32
gzipping man pages under /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32/lib
patching script interpreter paths in /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32
checking for references to /build in /nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32...
/nix/store/rbq5l7nrglwfc61wb0x4684hw823hd4b-libowfat-0.32
```
