From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.3.0 -> 2.4.0
Date: Wed, 07 Mar 2018 01:04:17 +0000
Message-ID: <36400.c370985660@nixpkgs.nixlore.dev>
In-Reply-To: <36400@nixpkgs.nixlore.dev>
References: <36400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36400#issuecomment-370985660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36400&attempt_id=7908dea1-1fce-4b82-a5f2-7cf462df3c5b)

Partial log (click to expand)
```
shrinking /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/lib/libr_bp.so.2.4.0
shrinking /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/lib/libr_util.so.2.4.0
gzipping man pages under /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/lib  /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/bin 
patching script interpreter paths in /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0
/nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-radare2-2.4.0.drv-0 in /nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0...
/nix/store/4qydrlm8ldxy055y921ip02a9bdvy73w-radare2-2.4.0
```
