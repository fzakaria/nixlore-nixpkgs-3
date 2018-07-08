From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jgmenu: 1.0 -> 1.1
Date: Sun, 08 Jul 2018 06:47:44 +0000
Message-ID: <43189.c403266692@nixpkgs.nixlore.dev>
In-Reply-To: <43189@nixpkgs.nixlore.dev>
References: <43189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43189#issuecomment-403266692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43189&attempt_id=195c1968-d91c-4bc8-bd6f-dcbba5c86db3)

Attempted: jgmenu

Partial log (click to expand)
```
/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu-ff-bookmarks.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu-places.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu-init.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/bin/jgmenu_run: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1...
wrapping `/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu-config.py'...
wrapping `/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu-unity-hack.py'...
wrapping `/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1/lib/jgmenu/jgmenu-pmenu.py'...
/nix/store/x1c338nvd8y6j1zwm54j6fj7gkpdl724-jgmenu-1.1
```
