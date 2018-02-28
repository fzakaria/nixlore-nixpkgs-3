From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nq: 0.1 -> 0.2.2
Date: Wed, 28 Feb 2018 02:31:57 +0000
Message-ID: <35924.c369100348@nixpkgs.nixlore.dev>
In-Reply-To: <35924@nixpkgs.nixlore.dev>
References: <35924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35924#issuecomment-369100348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35924&attempt_id=a59b7776-046e-4fee-9b08-2c1fec2ecc9c)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2
shrinking /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2/bin/nq
shrinking /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2/bin/fq
gzipping man pages under /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2/bin 
patching script interpreter paths in /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2
/nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2/bin/tq: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-nq-0.2.2.drv-0 in /nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2...
/nix/store/gfc63cqbz4z2fr3isin4lnchlgh0kwfm-nq-0.2.2
```
