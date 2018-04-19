From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planarity: init at 3.0.0.5
Date: Thu, 19 Apr 2018 06:33:57 +0000
Message-ID: <38800.c382626095@nixpkgs.nixlore.dev>
In-Reply-To: <38800@nixpkgs.nixlore.dev>
References: <38800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38800#issuecomment-382626095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38800&attempt_id=b90ab1f7-69d2-428a-b4dc-816082c0c0e2)

Attempted: planarity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5
shrinking /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5/bin/planarity
shrinking /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5/lib/libplanarity.so.0.0.0
gzipping man pages under /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5/lib  /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5/bin
patching script interpreter paths in /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5
checking for references to /build in /nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5...
/nix/store/rv12vsm6mrsn7hvdnzq2p4dnvdgm8ayw-planarity-3.0.0.5
```
