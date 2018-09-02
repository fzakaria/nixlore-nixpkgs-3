From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FreeOrion 0.4.7.1 -> 0.4.8
Date: Sun, 02 Sep 2018 19:40:28 +0000
Message-ID: <45943.c417954854@nixpkgs.nixlore.dev>
In-Reply-To: <45943@nixpkgs.nixlore.dev>
References: <45943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45943#issuecomment-417954854
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45943&attempt_id=2deec90a-ba2c-4cf7-8e2a-bb2adbfc6366)

Attempted: freeorion

Partial log (click to expand)
```
shrinking /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/lib/freeorion/libfreeorionparse.so
shrinking /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/lib/freeorion/libfreeorioncommon.so
shrinking /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/bin/.freeorion-wrapped
shrinking /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/bin/freeorionca
shrinking /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/bin/freeoriond
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/lib  /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/bin
patching script interpreter paths in /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8
/nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8/fixpaths/fix-paths: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ijnq3ypbdpk888k7j0c002ycqhmc5i97-freeorion-0.4.8...
```
