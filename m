From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: init at 2.0.2
Date: Sun, 19 Aug 2018 15:13:01 +0000
Message-ID: <45294.c414134304@nixpkgs.nixlore.dev>
In-Reply-To: <45294@nixpkgs.nixlore.dev>
References: <45294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45294#issuecomment-414134304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45294&attempt_id=f0e353de-fa53-4fcd-97ab-5d5a2412d735)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2
shrinking /nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2/lib/libscsdir.so
shrinking /nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2/lib/libscsindir.so
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2/lib
patching script interpreter paths in /nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2
checking for references to /build in /nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2...
/nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2
```
