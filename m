From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.8.2 -> 0.9
Date: Sat, 26 May 2018 13:55:29 +0000
Message-ID: <40965.c392263158@nixpkgs.nixlore.dev>
In-Reply-To: <40965@nixpkgs.nixlore.dev>
References: <40965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40965#issuecomment-392263158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40965&attempt_id=b7294400-e01d-463f-a805-e5409fb05156)

Attempted: jgmenu

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9
/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/lib/jgmenu/jgmenu-ff-bookmarks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9...
wrapping `/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/lib/jgmenu/jgmenu-pmenu.py'...
wrapping `/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/lib/jgmenu/jgmenu-unity-hack.py'...
wrapping `/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9/lib/jgmenu/jgmenu-config.py'...
/nix/store/3q03qdjfll85gyv3hbkj0y7gymih77c2-jgmenu-0.9
```
