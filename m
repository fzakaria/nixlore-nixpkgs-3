From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: replace glibc-2.27 patch w/upstream variant
Date: Mon, 26 Mar 2018 20:08:13 +0000
Message-ID: <37888.c376294920@nixpkgs.nixlore.dev>
In-Reply-To: <37888@nixpkgs.nixlore.dev>
References: <37888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37888#issuecomment-376294920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37888&attempt_id=a8d4dd58-18a2-412b-8ea4-5535f3358aef)

Attempted: xfsprogs

Partial log (click to expand)
```
shrinking /nix/store/0l9hhrida7vwh704606iv8zl6a34n1dc-xfsprogs-4.14.0/lib/libxfs.so.0.0.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0l9hhrida7vwh704606iv8zl6a34n1dc-xfsprogs-4.14.0/lib
patching script interpreter paths in /nix/store/0l9hhrida7vwh704606iv8zl6a34n1dc-xfsprogs-4.14.0
checking for references to /build in /nix/store/0l9hhrida7vwh704606iv8zl6a34n1dc-xfsprogs-4.14.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/sq08600cna79p4cwmab2fzl6bfj0xj5f-xfsprogs-4.14.0-doc
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/sq08600cna79p4cwmab2fzl6bfj0xj5f-xfsprogs-4.14.0-doc
checking for references to /build in /nix/store/sq08600cna79p4cwmab2fzl6bfj0xj5f-xfsprogs-4.14.0-doc...
/nix/store/w4hiynajhwk287nrx9f1f7xpw2wv2wsh-xfsprogs-4.14.0-bin
```
