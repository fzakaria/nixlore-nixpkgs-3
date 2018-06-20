From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.10.6 -> 1.10.7
Date: Wed, 20 Jun 2018 16:27:21 +0000
Message-ID: <42303.c398812602@nixpkgs.nixlore.dev>
In-Reply-To: <42303@nixpkgs.nixlore.dev>
References: <42303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42303#issuecomment-398812602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42303&attempt_id=7c850a2a-0323-4eec-a2d8-5196b672343c)

Attempted: parity

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7
shrinking /nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7/bin/librlp_derive.so
shrinking /nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7/bin/parity
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7/bin
patching script interpreter paths in /nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7
checking for references to /build in /nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7...
/nix/store/08awzv0lryahpd6glp26yqsdjngglbir-parity-1.10.7
```
