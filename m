From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 0.9 -> 1.0
Date: Thu, 14 Jun 2018 12:32:50 +0000
Message-ID: <42006.c397277364@nixpkgs.nixlore.dev>
In-Reply-To: <42006@nixpkgs.nixlore.dev>
References: <42006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42006#issuecomment-397277364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42006&attempt_id=8a29b093-cd8a-4b4a-b037-afeb828add86)

Attempted: jgmenu

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0
/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/lib/jgmenu/jgmenu-ff-bookmarks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0...
wrapping `/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/lib/jgmenu/jgmenu-config.py'...
wrapping `/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/lib/jgmenu/jgmenu-unity-hack.py'...
wrapping `/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0/lib/jgmenu/jgmenu-pmenu.py'...
/nix/store/658cymabg3nb8aagw2sjp7vfjrvpz003-jgmenu-1.0
```
