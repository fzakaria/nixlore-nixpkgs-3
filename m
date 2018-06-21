From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hub: remove go compiler from runtime closure
Date: Thu, 21 Jun 2018 23:10:34 +0000
Message-ID: <42354.c399271454@nixpkgs.nixlore.dev>
In-Reply-To: <42354@nixpkgs.nixlore.dev>
References: <42354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42354#issuecomment-399271454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42354&attempt_id=83235a92-9d90-4485-8630-491f635673c9)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
groff -Wall -mtty-char -mandoc -Tutf8 -rLL=87n share/man/man1/hub-remote.1.ronn | col -b >share/man/man1/hub-remote.1.txt
groff -Wall -mtty-char -mandoc -Tutf8 -rLL=87n share/man/man1/hub-submodule.1.ronn | col -b >share/man/man1/hub-submodule.1.txt
post-installation fixup
gzipping man pages under /nix/store/1la8clvk2lns7spclxsbxrx3gxkd5zjd-hub-2.4.0-bin/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1la8clvk2lns7spclxsbxrx3gxkd5zjd-hub-2.4.0-bin/bin
patching script interpreter paths in /nix/store/1la8clvk2lns7spclxsbxrx3gxkd5zjd-hub-2.4.0-bin
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/iz5yg6vkl7y3ashh6q2n8yyqf2aryxwi-hub-2.4.0
/nix/store/1la8clvk2lns7spclxsbxrx3gxkd5zjd-hub-2.4.0-bin
```
