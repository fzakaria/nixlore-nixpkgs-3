From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.20 -> 4.0.21
Date: Sat, 24 Nov 2018 20:12:31 +0000
Message-ID: <50993.c441392705@nixpkgs.nixlore.dev>
In-Reply-To: <50993@nixpkgs.nixlore.dev>
References: <50993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50993#issuecomment-441392705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50993&attempt_id=81808dd8-5b06-4cfe-b55c-be4aeb77c80d)

Attempted: mtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin
patching script interpreter paths in /nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21...
/nix/store/43bs3xihqv1g52hl9cpj5bjqi5zrhp1i-mtools-4.0.21
```
