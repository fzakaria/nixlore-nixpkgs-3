From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yank: 1.0.0 -> 1.1.0
Date: Thu, 08 Nov 2018 16:16:39 +0000
Message-ID: <49914.c437055221@nixpkgs.nixlore.dev>
In-Reply-To: <49914@nixpkgs.nixlore.dev>
References: <49914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49914#issuecomment-437055221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49914&attempt_id=09ad6e5b-08eb-4930-86a0-a39994117a7c)

Attempted: yank

Partial log (click to expand)
```
installing
install flags: SHELL=/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash YANKCMD=/nix/store/lkajqd34q8n9nd5f40479g0v791m2apr-xsel-unstable-2016-09-02/bin/xsel PREFIX=\$\(out\) install
install -s -m 0755 yank /nix/store/13nwjk8h98xj1cmjma0mbdwpzv217gl0-yank-1.1.0/bin
install -m 0644 yank.1 /nix/store/13nwjk8h98xj1cmjma0mbdwpzv217gl0-yank-1.1.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/13nwjk8h98xj1cmjma0mbdwpzv217gl0-yank-1.1.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/13nwjk8h98xj1cmjma0mbdwpzv217gl0-yank-1.1.0/bin
patching script interpreter paths in /nix/store/13nwjk8h98xj1cmjma0mbdwpzv217gl0-yank-1.1.0
/nix/store/13nwjk8h98xj1cmjma0mbdwpzv217gl0-yank-1.1.0
```
