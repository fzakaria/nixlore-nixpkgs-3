From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toxvpn: use default libtoxcore
Date: Mon, 02 Jul 2018 02:57:56 +0000
Message-ID: <42857.c401658259@nixpkgs.nixlore.dev>
In-Reply-To: <42857@nixpkgs.nixlore.dev>
References: <42857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42857#issuecomment-401658259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42857&attempt_id=4c06bfa9-abd7-44cb-a9f1-ccaab711823e)

Attempted: toxvpn

Partial log (click to expand)
```
-h              print this help
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17
shrinking /nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17/bin/toxvpn
shrinking /nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17/bin/toxvpn-remote
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17/bin
patching script interpreter paths in /nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17
checking for references to /build in /nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17...
/nix/store/mmx6w6yr10qxvzd732fac3nrryyy7mis-toxvpn-2018-04-17
```
