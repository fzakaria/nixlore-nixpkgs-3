From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxvpn: use default libtoxcore
Date: Mon, 02 Jul 2018 02:58:13 +0000
Message-ID: <42857.c401658303@nixpkgs.nixlore.dev>
In-Reply-To: <42857@nixpkgs.nixlore.dev>
References: <42857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42857#issuecomment-401658303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42857&attempt_id=5dcdbed6-1940-4f15-9b85-68459e668f82)

Attempted: toxvpn

Partial log (click to expand)
```
-h              print this help
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17
shrinking /nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17/bin/toxvpn-remote
shrinking /nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17/bin/toxvpn
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17/bin
patching script interpreter paths in /nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17
checking for references to /build in /nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17...
/nix/store/x5a3mazqk58yxvyg6a6j0rira6g2lih8-toxvpn-2018-04-17
```
