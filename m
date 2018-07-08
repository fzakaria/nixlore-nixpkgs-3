From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.9 -> 0.5.10
Date: Sun, 08 Jul 2018 11:21:59 +0000
Message-ID: <43211.c403280725@nixpkgs.nixlore.dev>
In-Reply-To: <43211@nixpkgs.nixlore.dev>
References: <43211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43211#issuecomment-403280725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43211&attempt_id=7fb01b9f-ba32-4fc7-9e81-11eced707900)

Attempted: baresip

Partial log (click to expand)
```
shrinking /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/lib/baresip/modules/ice.so
shrinking /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/lib/baresip/modules/turn.so
shrinking /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/lib/baresip/modules/stun.so
shrinking /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/lib/baresip/modules/dtmfio.so
shrinking /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/bin/baresip
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/lib  /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10/bin
patching script interpreter paths in /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10
checking for references to /build in /nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10...
/nix/store/0p5ws4lmnczdkrkxmbma8688q7s5w6l5-baresip-0.5.10
```
