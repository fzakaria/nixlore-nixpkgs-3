From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: 1.97pl1 -> 2.00
Date: Tue, 22 May 2018 07:32:09 +0000
Message-ID: <40911.c390891441@nixpkgs.nixlore.dev>
In-Reply-To: <40911@nixpkgs.nixlore.dev>
References: <40911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40911#issuecomment-390891441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40911&attempt_id=bf1141ac-b101-4c6a-a8eb-cd68c0748ca2)

Attempted: proverif

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00
shrinking /nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00/bin/proveriftotex
shrinking /nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00/bin/proverif
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00/bin
patching script interpreter paths in /nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00
checking for references to /build in /nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00...
/nix/store/rw9k3g9l5nfgdnq7nfy38bj5n44xcxqs-proverif-2.00
```
