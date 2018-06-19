From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-menus: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 13:53:04 +0000
Message-ID: <42234.c398406740@nixpkgs.nixlore.dev>
In-Reply-To: <42234@nixpkgs.nixlore.dev>
References: <42234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42234#issuecomment-398406740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42234&attempt_id=6d63a525-c479-41c6-afed-b6ce17224ac3)

Attempted: mate.mate-menus

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1
shrinking /nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1/lib/python2.7/site-packages/matemenu.so
shrinking /nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1/lib/libmate-menu.so.2.4.9
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1/lib
patching script interpreter paths in /nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1
checking for references to /build in /nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1...
/nix/store/0ppkvx6j3m3fgyv88khiipbsyr7jhkr3-mate-menus-1.20.1
```
