From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: musl patches
Date: Mon, 26 Mar 2018 00:10:52 +0000
Message-ID: <37815.c376015156@nixpkgs.nixlore.dev>
In-Reply-To: <37815@nixpkgs.nixlore.dev>
References: <37815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37815#issuecomment-376015156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37815&attempt_id=02b822a0-cf66-4cdf-9cdb-013bd81e4848)

Attempted: qemu

Partial log (click to expand)
```
install -d -m 0755 "/nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1/bin"
install -c -m 0755 qemu-system-xtensaeb  "/nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1/bin"
strip "/nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1/bin/qemu-system-xtensaeb"
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1/share/man/
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1/bin
patching script interpreter paths in /nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1
/nix/store/23kzfd06l1fx4rrgcvnbx6xw50s3dkls-qemu-2.11.1
```
