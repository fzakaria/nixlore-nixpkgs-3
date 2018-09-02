From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Sun, 02 Sep 2018 14:51:21 +0000
Message-ID: <45730.c417936139@nixpkgs.nixlore.dev>
In-Reply-To: <45730@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#issuecomment-417936139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45730&attempt_id=d014f020-6127-491b-9a25-6652471d2df0)

Attempted: snakemake

Partial log (click to expand)
```
/build/snakemake-5.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2/lib  /nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2/bin
patching script interpreter paths in /nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2
checking for references to /build in /nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2...
wrapping `/nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2/bin/snakemake-bash-completion'...
wrapping `/nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2/bin/snakemake'...
/nix/store/0h631fx7pqfkx3grv5g6d5m0b0jrxzlz-python3.6-snakemake-5.2.2
```
