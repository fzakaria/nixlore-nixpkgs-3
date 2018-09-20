From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.6 -> 3.7
Date: Thu, 20 Sep 2018 19:52:51 +0000
Message-ID: <47044.c423311338@nixpkgs.nixlore.dev>
In-Reply-To: <47044@nixpkgs.nixlore.dev>
References: <47044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47044#issuecomment-423311338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47044&attempt_id=e2ab35ba-7819-4daf-b865-336f87567c1c)

Attempted: googler

Partial log (click to expand)
```
install -m644 googler.1.gz /nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7/share/man/man1
install -m644 README.md /nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7/share/doc/googler
rm -f googler.1.gz
post-installation fixup
gzipping man pages under /nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7/bin
patching script interpreter paths in /nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7
/nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/bin/python3"
/nix/store/2famy0wwmnpcar45m4qw6isinifca87p-googler-3.7
```
