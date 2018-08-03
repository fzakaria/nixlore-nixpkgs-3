From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: use python3
Date: Fri, 03 Aug 2018 16:17:49 +0000
Message-ID: <44410.c410303614@nixpkgs.nixlore.dev>
In-Reply-To: <44410@nixpkgs.nixlore.dev>
References: <44410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44410#issuecomment-410303614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44410&attempt_id=04919e6e-6980-49ed-9184-e3869f701e03)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/4zx6g87zipa39czr4x7x7syli1w3w27p-sleuthkit-4.6.1/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zx6g87zipa39czr4x7x7syli1w3w27p-sleuthkit-4.6.1/lib  /nix/store/4zx6g87zipa39czr4x7x7syli1w3w27p-sleuthkit-4.6.1/bin
patching script interpreter paths in /nix/store/4zx6g87zipa39czr4x7x7syli1w3w27p-sleuthkit-4.6.1
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/4zx6g87zipa39czr4x7x7syli1w3w27p-sleuthkit-4.6.1...
/nix/store/4zx6g87zipa39czr4x7x7syli1w3w27p-sleuthkit-4.6.1
```
