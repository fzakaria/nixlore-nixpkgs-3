From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.9 -> 1.0
Date: Thu, 14 Jun 2018 12:32:12 +0000
Message-ID: <42006.c397277191@nixpkgs.nixlore.dev>
In-Reply-To: <42006@nixpkgs.nixlore.dev>
References: <42006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42006#issuecomment-397277191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42006&attempt_id=b1101f86-9ebb-400f-9848-74455966d8bd)

Attempted: jgmenu

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0
/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/lib/jgmenu/jgmenu-ff-bookmarks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0...
wrapping `/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/lib/jgmenu/jgmenu-pmenu.py'...
wrapping `/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/lib/jgmenu/jgmenu-unity-hack.py'...
wrapping `/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0/lib/jgmenu/jgmenu-config.py'...
/nix/store/vpa11fifwvfrf98sl02ypf1cydnwffm9-jgmenu-1.0
```
