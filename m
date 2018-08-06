From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duktape: 2.2.1 -> 2.3.0
Date: Mon, 06 Aug 2018 11:56:49 +0000
Message-ID: <44551.c410683716@nixpkgs.nixlore.dev>
In-Reply-To: <44551@nixpkgs.nixlore.dev>
References: <44551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44551#issuecomment-410683716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44551&attempt_id=5ebb0954-e966-486d-a0c2-802ac96cc0f3)

Attempted: duktape

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0
shrinking /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0/lib/libduktaped.so.203.20300
shrinking /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0/lib/libduktape.so.203.20300
shrinking /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0/bin/duk
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0/lib  /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0/bin
patching script interpreter paths in /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0
checking for references to /build in /nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0...
/nix/store/6hzvhh0g5lygkh67dqfjinwrg976g7f0-duktape-2.3.0
```
