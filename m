From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.12 -> 1.0.13
Date: Wed, 08 Aug 2018 19:53:22 +0000
Message-ID: <44747.c411531149@nixpkgs.nixlore.dev>
In-Reply-To: <44747@nixpkgs.nixlore.dev>
References: <44747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44747#issuecomment-411531149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44747&attempt_id=2b3dd81d-7804-4e11-bbe9-c864eacd6972)

Attempted: mdp

Partial log (click to expand)
```
install -m 644 mdp.1 /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13/share/man/man1/mdp.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13
shrinking /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13/bin/mdp
gzipping man pages under /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13/bin
patching script interpreter paths in /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13
checking for references to /build in /nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13...
/nix/store/1k0347n227bfrfhdq2k6f714hxcdsw0z-mdp-1.0.13
```
