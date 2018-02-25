From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbc: 2.9.5 -> 2.9.9
Date: Sun, 25 Feb 2018 22:13:06 +0000
Message-ID: <35583.c368349962@nixpkgs.nixlore.dev>
In-Reply-To: <35583@nixpkgs.nixlore.dev>
References: <35583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35583#issuecomment-368349962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35583&attempt_id=bb823e37-f097-4951-aa67-c4b00b9b57d9)

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-cbc-2.9.9.drv-0/Cbc-2.9.9'
make[2]: Entering directory '/private/tmp/nix-build-cbc-2.9.9.drv-0/Cbc-2.9.9'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-cbc-2.9.9.drv-0/Cbc-2.9.9'
make[1]: Leaving directory '/private/tmp/nix-build-cbc-2.9.9.drv-0/Cbc-2.9.9'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nx1aw9fk4y3hhibaark3ssx91z4768f1-cbc-2.9.9/lib  /nix/store/nx1aw9fk4y3hhibaark3ssx91z4768f1-cbc-2.9.9/bin
patching script interpreter paths in /nix/store/nx1aw9fk4y3hhibaark3ssx91z4768f1-cbc-2.9.9
```
