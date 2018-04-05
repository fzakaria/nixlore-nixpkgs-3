From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apg: Darwin support
Date: Thu, 05 Apr 2018 17:07:14 +0000
Message-ID: <38466.c379007452@nixpkgs.nixlore.dev>
In-Reply-To: <38466@nixpkgs.nixlore.dev>
References: <38466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38466#issuecomment-379007452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38466&attempt_id=3c6568fa-54e0-4aea-b53c-5c28d385f1e5)

Attempted: apg

Partial log (click to expand)
```
moving /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b/man to /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b
shrinking /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b/bin/apgbfm
shrinking /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b/bin/apg
gzipping man pages under /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b/bin
patching script interpreter paths in /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b
checking for references to /build in /nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b...
/nix/store/gf8v5hkyil1lg6bp7l8igw88a8m9fwag-apg-2.3.0b
```
