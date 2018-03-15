From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stabber: init at 2016-11-09
Date: Thu, 15 Mar 2018 04:43:37 +0000
Message-ID: <36988.c373259263@nixpkgs.nixlore.dev>
In-Reply-To: <36988@nixpkgs.nixlore.dev>
References: <36988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36988#issuecomment-373259263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36988&attempt_id=50084189-e9cc-4bec-a335-a73f044beda3)

Attempted: stabber

Partial log (click to expand)
```
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c .libs/stabber /nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/bin/stabber
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/include'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 stabber.h '/nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/include'
make[1]: Leaving directory '/private/tmp/nix-build-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4.drv-0/source'
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/lib  /nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4/bin
patching script interpreter paths in /nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
/nix/store/glbpcxnzxz78i87c49jkxpi74ka8chwc-stabber-ed75087e4483233eb2cc5472dbd85ddfb7a1d4d4
```
