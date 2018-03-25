From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Sun, 25 Mar 2018 23:16:45 +0000
Message-ID: <37807.c376011915@nixpkgs.nixlore.dev>
In-Reply-To: <37807@nixpkgs.nixlore.dev>
References: <37807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37807#issuecomment-376011915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37807&attempt_id=d663ff0a-9b6f-49fe-9d42-ad8df0ecc7ee)

Attempted: libpipeline

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpipeline-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0
shrinking /nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0/lib/libpipeline.so.1.5.0
gzipping man pages under /nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0/lib
patching script interpreter paths in /nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0
checking for references to /build in /nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0...
/nix/store/46wnni44dkcdfpmcajg79b83y8mp3wh6-libpipeline-1.5.0
```
