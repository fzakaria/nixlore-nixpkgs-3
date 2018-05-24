From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.5 -> 3.6
Date: Thu, 24 May 2018 23:54:57 +0000
Message-ID: <41064.c391900628@nixpkgs.nixlore.dev>
In-Reply-To: <41064@nixpkgs.nixlore.dev>
References: <41064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41064#issuecomment-391900628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41064&attempt_id=86b7a43a-623f-47e7-b755-c6424f313dd1)

Attempted: googler

Partial log (click to expand)
```
install -m644 googler.1.gz /nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6/share/man/man1
install -m644 README.md /nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6/share/doc/googler
rm -f googler.1.gz
post-installation fixup
gzipping man pages under /nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6/bin
patching script interpreter paths in /nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6
/nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/bin/python3"
/nix/store/xk9d6w59shm2wn6cah4m42dv0zrprizg-googler-3.6
```
