From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connect: works on darwin
Date: Mon, 18 Jun 2018 20:22:00 +0000
Message-ID: <42172.c398182967@nixpkgs.nixlore.dev>
In-Reply-To: <42172@nixpkgs.nixlore.dev>
References: <42172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42172#issuecomment-398182967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42172&attempt_id=21743885-b751-408b-852f-0414e096cbfe)

Attempted: connect

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash CC=cc
cc -DBIND_8_COMPAT=1 -DSOCKLEN_T=socklen_t   -c -o connect.o connect.c
cc   connect.o  -lresolv -o connect
installing
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iz8w2ivzhjqwfyarn7wjqlpwqzhar17m-connect-1.105/bin
patching script interpreter paths in /nix/store/iz8w2ivzhjqwfyarn7wjqlpwqzhar17m-connect-1.105
/nix/store/iz8w2ivzhjqwfyarn7wjqlpwqzhar17m-connect-1.105
```
