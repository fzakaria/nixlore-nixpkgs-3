From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.arbtt: jailbreak
Date: Mon, 08 Oct 2018 09:58:34 +0000
Message-ID: <48000.c427779155@nixpkgs.nixlore.dev>
In-Reply-To: <48000@nixpkgs.nixlore.dev>
References: <48000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48000#issuecomment-427779155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48000&attempt_id=d0ba24f0-e1e3-4832-9d16-6e173e9fe55c)

Attempted: haskellPackages.arbtt

Partial log (click to expand)
```
shrinking /nix/store/fpdlbq8lrzq2l1kgp89brg25mph9fjcr-arbtt-0.10.0.2/bin/arbtt-stats
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fpdlbq8lrzq2l1kgp89brg25mph9fjcr-arbtt-0.10.0.2/bin
patching script interpreter paths in /nix/store/fpdlbq8lrzq2l1kgp89brg25mph9fjcr-arbtt-0.10.0.2
checking for references to /build in /nix/store/fpdlbq8lrzq2l1kgp89brg25mph9fjcr-arbtt-0.10.0.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/6fwvbn8rfhv4pkysdmzscbcj20psizvv-arbtt-0.10.0.2-doc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6fwvbn8rfhv4pkysdmzscbcj20psizvv-arbtt-0.10.0.2-doc
checking for references to /build in /nix/store/6fwvbn8rfhv4pkysdmzscbcj20psizvv-arbtt-0.10.0.2-doc...
/nix/store/fpdlbq8lrzq2l1kgp89brg25mph9fjcr-arbtt-0.10.0.2
```
