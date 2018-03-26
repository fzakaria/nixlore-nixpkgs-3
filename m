From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 20:55:03 +0000
Message-ID: <37892.c376308490@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376308490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=fd0a347b-cd91-4093-ab8b-d70ea9c33cb9)

Attempted: qemu_test

The following builds were skipped because they don't evaluate on x86_64-darwin: virglrenderer

Partial log (click to expand)
```
install -d -m 0755 "/nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1/bin"
install -c -m 0755 qemu-system-x86_64  "/nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1/bin"
strip "/nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1/bin/qemu-system-x86_64"
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1/share/man/
strip is /nix/store/5fc1zygrlgfdzkfk1hajdw81czs5v9y9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1/bin
patching script interpreter paths in /nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1
/nix/store/yzcb1i679bzf8azjis7qbzh1a0r30gkr-qemu-host-cpu-only-for-vm-tests-2.11.1
```
