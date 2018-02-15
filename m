From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add completions and man page to package
Date: Thu, 15 Feb 2018 08:37:08 +0000
Message-ID: <34996.c365858455@nixpkgs.nixlore.dev>
In-Reply-To: <34996@nixpkgs.nixlore.dev>
References: <34996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34996#issuecomment-365858455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34996&attempt_id=852effaa-763b-4ea7-bc84-3a452ff693be)

Partial log (click to expand)
```
shrinking /nix/store/ld38lba7s60qgkgirvfp3vj1k4ajfyhn-restic-0.8.1-bin/bin/restic
cannot find section .dynamic
gzipping man pages under /nix/store/ld38lba7s60qgkgirvfp3vj1k4ajfyhn-restic-0.8.1-bin/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ld38lba7s60qgkgirvfp3vj1k4ajfyhn-restic-0.8.1-bin/bin
patching script interpreter paths in /nix/store/ld38lba7s60qgkgirvfp3vj1k4ajfyhn-restic-0.8.1-bin
checking for references to /build in /nix/store/ld38lba7s60qgkgirvfp3vj1k4ajfyhn-restic-0.8.1-bin...
cannot find section .dynamic
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
/nix/store/ld38lba7s60qgkgirvfp3vj1k4ajfyhn-restic-0.8.1-bin
```
