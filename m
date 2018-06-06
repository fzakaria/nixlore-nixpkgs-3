From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parity: 1.9.7 -> 1.10.6 [SECURITY UPDATES]
Date: Wed, 06 Jun 2018 13:48:03 +0000
Message-ID: <41578.c395074580@nixpkgs.nixlore.dev>
In-Reply-To: <41578@nixpkgs.nixlore.dev>
References: <41578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41578#issuecomment-395074580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41578&attempt_id=7bdd5e04-7030-4ec3-8fcf-36f56d004b53)

Attempted: parity

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6
shrinking /nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6/bin/librlp_derive.so
shrinking /nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6/bin/parity
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6/bin
patching script interpreter paths in /nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6
checking for references to /build in /nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6...
/nix/store/fjmpglf51v3jxjrk2yp8k86snp70knmb-parity-1.10.6
```
