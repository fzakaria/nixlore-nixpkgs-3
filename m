From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 2.2.3 -> 2.3.1
Date: Sat, 10 Nov 2018 07:37:52 +0000
Message-ID: <50139.c437565299@nixpkgs.nixlore.dev>
In-Reply-To: <50139@nixpkgs.nixlore.dev>
References: <50139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50139#issuecomment-437565299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50139&attempt_id=3921ef16-2c4b-4b73-a67f-b8b195f944e4)

Attempted: cheat

Partial log (click to expand)
```
Requirement already satisfied: pygments>=1.6.0 in /nix/store/xawkkdflkmsi2zmp2h1dg6lx1sff3l12-python3.6-Pygments-2.2.0/lib/python3.6/site-packages (from cheat==2.3.1) (2.2.0)
Installing collected packages: cheat
Successfully installed cheat-2.3.1
/private/tmp/nix-build-cheat-2.3.1.drv-0/source
post-installation fixup
gzipping man pages under /nix/store/3sbana7d69kf6m52cq1lwyankzanwqqp-cheat-2.3.1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3sbana7d69kf6m52cq1lwyankzanwqqp-cheat-2.3.1/lib  /nix/store/3sbana7d69kf6m52cq1lwyankzanwqqp-cheat-2.3.1/bin
patching script interpreter paths in /nix/store/3sbana7d69kf6m52cq1lwyankzanwqqp-cheat-2.3.1
wrapping `/nix/store/3sbana7d69kf6m52cq1lwyankzanwqqp-cheat-2.3.1/bin/cheat'...
```
