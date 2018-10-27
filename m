From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.4 -> 1.1.5
Date: Sat, 27 Oct 2018 05:31:30 +0000
Message-ID: <49213.c433592733@nixpkgs.nixlore.dev>
In-Reply-To: <49213@nixpkgs.nixlore.dev>
References: <49213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49213#issuecomment-433592733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49213&attempt_id=b3c9d175-0cec-494f-8fc2-2a2f1f852c8a)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5/lib/cmake/nanomsg-1.1.5/nanomsg-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5
shrinking /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5/lib/libnanomsg.so.5.1.0
shrinking /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5/bin/nanocat
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5/lib  /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5/bin
patching script interpreter paths in /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5
checking for references to /build in /nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5...
/nix/store/hpqpqqmdznzr797v62hmiskgz23jgy54-nanomsg-1.1.5
```
