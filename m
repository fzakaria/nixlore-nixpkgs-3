From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropolis: 2010-12-18 -> 20100418
Date: Fri, 09 Mar 2018 08:41:11 +0000
Message-ID: <36617.c371749104@nixpkgs.nixlore.dev>
In-Reply-To: <36617@nixpkgs.nixlore.dev>
References: <36617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36617#issuecomment-371749104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36617&attempt_id=702bbf2a-55eb-4068-ba36-246a34cce9c3)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418
shrinking /nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418/usr/share/games/micropolis/res/sim
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418/bin 
patching script interpreter paths in /nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418
/nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418/usr/share/games/micropolis/res/sounds/player: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418/usr/share/games/micropolis/Micropolis: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-micropolis-20100418.drv-0 in /nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418...
/nix/store/w3xni9xaz0gg166j0mmsbd0fymw58vr8-micropolis-20100418
```
