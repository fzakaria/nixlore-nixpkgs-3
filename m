From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xgboost: fix build
Date: Thu, 19 Jul 2018 11:57:07 +0000
Message-ID: <43809.c406250846@nixpkgs.nixlore.dev>
In-Reply-To: <43809@nixpkgs.nixlore.dev>
References: <43809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43809#issuecomment-406250846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43809&attempt_id=61262fed-d13c-4bbb-80e5-78e1bb0334d5)

Attempted: xgboost

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72
shrinking /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72/lib/libxgboost.so
shrinking /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72/bin/xgboost
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72/lib  /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72/bin
patching script interpreter paths in /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72
checking for references to /build in /nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72...
/nix/store/dni9473cw0bh335ps0gz5778ybwa5qyj-xgboost-0.72
```
