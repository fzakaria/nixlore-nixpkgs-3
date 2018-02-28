From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: 0.16.575.639 -> 1.2.235
Date: Wed, 28 Feb 2018 04:23:35 +0000
Message-ID: <35978.c369117314@nixpkgs.nixlore.dev>
In-Reply-To: <35978@nixpkgs.nixlore.dev>
References: <35978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35978#issuecomment-369117314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35978&attempt_id=f7191494-72b7-44a5-818b-cdde1f1cbbfc)

Partial log (click to expand)
```
shrinking /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235/lib/psi-plus/plugins/libimageplugin.so
shrinking /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235/lib/psi-plus/plugins/libotrplugin.so
shrinking /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235/lib/psi-plus/plugins/libclientswitcherplugin.so
shrinking /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235/lib/psi-plus/plugins/libenummessagesplugin.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235/lib  /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235/bin 
patching script interpreter paths in /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235
checking for references to /tmp/nix-build-psi-plus-1.2.235.drv-0 in /nix/store/9z3lbwjmcvgxpicxnkqsqyn2bmkyqvsw-psi-plus-1.2.235...
postPatchMkspecs
postPatchMkspecs
```
