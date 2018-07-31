From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: init at 2.20
Date: Tue, 31 Jul 2018 21:51:16 +0000
Message-ID: <44178.c409379701@nixpkgs.nixlore.dev>
In-Reply-To: <44178@nixpkgs.nixlore.dev>
References: <44178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44178#issuecomment-409379701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44178&attempt_id=d572e9ba-4179-4029-a6b4-2c54652accb9)

Attempted: liblinear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20
shrinking /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20/bin/liblinear-predict
shrinking /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20/bin/liblinear-train
shrinking /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20/lib/liblinear.3.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20/lib  /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20/bin
patching script interpreter paths in /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20
checking for references to /build in /nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20...
/nix/store/3x8l7kqwmbc51926qi53cf7ai5j9lmrx-liblinear-2.20
```
