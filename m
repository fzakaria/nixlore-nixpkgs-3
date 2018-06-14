From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.5.1 -> 0.5.2
Date: Thu, 14 Jun 2018 06:56:13 +0000
Message-ID: <41967.c397191532@nixpkgs.nixlore.dev>
In-Reply-To: <41967@nixpkgs.nixlore.dev>
References: <41967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41967#issuecomment-397191532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41967&attempt_id=4ae21b5d-ac0a-434f-8d21-1f2b33540284)

Attempted: qjackctl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2
shrinking /nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2/bin/qjackctl
gzipping man pages under /nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2/bin
patching script interpreter paths in /nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2
checking for references to /build in /nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/1428k36qdgk1fsx0czjkkkv4ixjbc42c-qjackctl-0.5.2
```
