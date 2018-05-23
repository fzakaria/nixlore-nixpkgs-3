From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.8.2 -> 0.9
Date: Wed, 23 May 2018 06:21:30 +0000
Message-ID: <40965.c391233545@nixpkgs.nixlore.dev>
In-Reply-To: <40965@nixpkgs.nixlore.dev>
References: <40965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40965#issuecomment-391233545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40965&attempt_id=7d9d9c9a-8166-415a-ac21-fb2627cb4730)

Attempted: jgmenu

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9
/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/lib/jgmenu/jgmenu-ff-bookmarks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9...
wrapping `/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/lib/jgmenu/jgmenu-config.py'...
wrapping `/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/lib/jgmenu/jgmenu-unity-hack.py'...
wrapping `/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9/lib/jgmenu/jgmenu-pmenu.py'...
/nix/store/pwac5ca4xm0dsq0srnbd7aww4087bgwp-jgmenu-0.9
```
