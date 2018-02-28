From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.8.1 -> 3.9.1
Date: Wed, 28 Feb 2018 05:03:02 +0000
Message-ID: <36038.c369122534@nixpkgs.nixlore.dev>
In-Reply-To: <36038@nixpkgs.nixlore.dev>
References: <36038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36038#issuecomment-369122534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36038&attempt_id=cf24589d-c77a-44dd-b3f8-6ddeaa172f08)

Partial log (click to expand)
```
shrinking /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1/lib/SuperCollider/plugins/GrainUGens.so
shrinking /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1/lib/SuperCollider/plugins/NoiseUGens_supernova.so
shrinking /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1/lib/SuperCollider/plugins/PanUGens_supernova.so
shrinking /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1/lib/SuperCollider/plugins/MulAddUGens.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1/lib  /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1/bin 
patching script interpreter paths in /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1
checking for references to /tmp/nix-build-supercollider-3.9.1.drv-0 in /nix/store/4wlhzjj8k4a49dvpzgwhll2m03hvvcz9-supercollider-3.9.1...
postPatchMkspecs
postPatchMkspecs
```
