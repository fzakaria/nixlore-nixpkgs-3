From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix darwin build
Date: Mon, 02 Jul 2018 22:54:20 +0000
Message-ID: <42894.c401961481@nixpkgs.nixlore.dev>
In-Reply-To: <42894@nixpkgs.nixlore.dev>
References: <42894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42894#issuecomment-401961481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42894&attempt_id=62245074-40dc-40cd-af1b-e0777611d94a)

Attempted: python37

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0/lib  /nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0/bin
patching script interpreter paths in /nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0
/nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0/lib/python3.7/config-3.7m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0/lib/python3.7/config-3.7m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0/lib/python3.7/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0/bin/python3.7m-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0...
wrong ELF type
/nix/store/6jlbzgrcwp3z2g4a85p2f6jmd5f6ab6p-python3-3.7.0
```
