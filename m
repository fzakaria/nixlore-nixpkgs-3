From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: 8.11 -> 8.12
Date: Mon, 20 Aug 2018 13:55:18 +0000
Message-ID: <45254.c414324618@nixpkgs.nixlore.dev>
In-Reply-To: <45254@nixpkgs.nixlore.dev>
References: <45254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45254#issuecomment-414324618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45254&attempt_id=868de4f2-bb10-4794-8ebf-6d11fd92a3b0)

Attempted: checkstyle

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wpvgqpiafh6s3d4j1ia2p4x6rgqa6nwn-checkstyle-8.12
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpvgqpiafh6s3d4j1ia2p4x6rgqa6nwn-checkstyle-8.12/bin
patching script interpreter paths in /nix/store/wpvgqpiafh6s3d4j1ia2p4x6rgqa6nwn-checkstyle-8.12
checking for references to /build in /nix/store/wpvgqpiafh6s3d4j1ia2p4x6rgqa6nwn-checkstyle-8.12...
/nix/store/wpvgqpiafh6s3d4j1ia2p4x6rgqa6nwn-checkstyle-8.12
```
