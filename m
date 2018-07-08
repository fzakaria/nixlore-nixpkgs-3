From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 1.0 -> 1.1
Date: Sun, 08 Jul 2018 06:53:00 +0000
Message-ID: <43189.c403266937@nixpkgs.nixlore.dev>
In-Reply-To: <43189@nixpkgs.nixlore.dev>
References: <43189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43189#issuecomment-403266937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43189&attempt_id=1dd82c9b-f14a-4433-9f23-ce47378deebe)

Attempted: jgmenu

Partial log (click to expand)
```
/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu-ff-bookmarks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu-places.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-jgmenu-1.1.drv-0 in /nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1...
wrapping `/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu-pmenu.py'...
wrapping `/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu-config.py'...
wrapping `/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1/lib/jgmenu/jgmenu-unity-hack.py'...
/nix/store/q8daz2xan3r6gl56iq7wzx83aqvskj06-jgmenu-1.1
```
