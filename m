From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Sun, 01 Jul 2018 22:39:28 +0000
Message-ID: <41902.c401638253@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-401638253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=b9f6c3e4-4f85-4949-95ac-efe28eab3b6e)

Attempted: wesnoth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3
shrinking /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3/bin/wesnoth
shrinking /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3/bin/wesnothd
gzipping man pages under /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3/bin
patching script interpreter paths in /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3
/nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3...
/nix/store/a09362w23fmb3wghq3348592y7byfcg2-wesnoth-1.14.3
```
