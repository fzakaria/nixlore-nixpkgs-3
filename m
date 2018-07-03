From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.9 -> 1.10
Date: Tue, 03 Jul 2018 22:05:20 +0000
Message-ID: <42948.c402305636@nixpkgs.nixlore.dev>
In-Reply-To: <42948@nixpkgs.nixlore.dev>
References: <42948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42948#issuecomment-402305636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42948&attempt_id=b371cd9f-8140-479c-852a-e640da9a9bbb)

Attempted: shared-mime-info

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10
shrinking /nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10/bin/update-mime-database
gzipping man pages under /nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10/bin
patching script interpreter paths in /nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10
checking for references to /build in /nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10...
/nix/store/f5hwvy335097p2w7gd4ani6biqwnkkx7-shared-mime-info-1.10
```
