From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.7 -> 1.8
Date: Mon, 07 May 2018 08:35:10 +0000
Message-ID: <40083.c386997636@nixpkgs.nixlore.dev>
In-Reply-To: <40083@nixpkgs.nixlore.dev>
References: <40083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40083#issuecomment-386997636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40083&attempt_id=e1f569ee-51ce-457d-916d-18890a5ae2d7)

Attempted: nnn

Partial log (click to expand)
```
install -m 0755 -d /nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8/share/man/man1
install -m 0644 nnn.1 /nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8/share/man/man1
install -m 0644 nlay.1 /nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8/bin
patching script interpreter paths in /nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8
/nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8/bin/nlay: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/rpsi8p38b3y804gns7sx468yixlr8vgq-nnn-1.8
```
