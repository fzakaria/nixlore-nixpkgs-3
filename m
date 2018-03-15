From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: 4.7 -> 4.8
Date: Thu, 15 Mar 2018 13:43:32 +0000
Message-ID: <37107.c373379884@nixpkgs.nixlore.dev>
In-Reply-To: <37107@nixpkgs.nixlore.dev>
References: <37107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37107#issuecomment-373379884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37107&attempt_id=70fe2e37-5c2e-4d9a-934b-5a0a1528c276)

Attempted: dmenu

Partial log (click to expand)
```
shrinking /nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8/bin/stest
shrinking /nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8/bin/dmenu
gzipping man pages under /nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8/bin
patching script interpreter paths in /nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8
/nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8/bin/dmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8/bin/dmenu_path: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8...
/nix/store/8jmk08ip9k5m8yxsr9shplqxppb0m3kd-dmenu-4.8
```
