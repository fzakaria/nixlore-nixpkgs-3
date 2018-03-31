From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.1.0 -> 6.2.0
Date: Sat, 31 Mar 2018 03:32:21 +0000
Message-ID: <38164.c377662580@nixpkgs.nixlore.dev>
In-Reply-To: <38164@nixpkgs.nixlore.dev>
References: <38164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38164#issuecomment-377662580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38164&attempt_id=d912ef8e-93f8-473a-84de-4adbe1b88d90)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngjljjr978nsw6086qr331awzpi3b5nc-pmd-6.2.0/lib  /nix/store/ngjljjr978nsw6086qr331awzpi3b5nc-pmd-6.2.0/bin
patching script interpreter paths in /nix/store/ngjljjr978nsw6086qr331awzpi3b5nc-pmd-6.2.0
/nix/store/ngjljjr978nsw6086qr331awzpi3b5nc-pmd-6.2.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/ngjljjr978nsw6086qr331awzpi3b5nc-pmd-6.2.0
```
