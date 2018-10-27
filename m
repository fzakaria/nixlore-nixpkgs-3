From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: init 0.1.11
Date: Sat, 27 Oct 2018 15:19:23 +0000
Message-ID: <49273.c433629513@nixpkgs.nixlore.dev>
In-Reply-To: <49273@nixpkgs.nixlore.dev>
References: <49273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49273#issuecomment-433629513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49273&attempt_id=6b97a2f1-9824-462d-96cd-be7772b8fd19)

Attempted: goku

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hq6f00k9q94dq2ljxx5x290lj5wsz26z-goku-0.1.11/bin
patching script interpreter paths in /nix/store/hq6f00k9q94dq2ljxx5x290lj5wsz26z-goku-0.1.11
/nix/store/hq6f00k9q94dq2ljxx5x290lj5wsz26z-goku-0.1.11/bin/gokuw: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/hq6f00k9q94dq2ljxx5x290lj5wsz26z-goku-0.1.11
```
