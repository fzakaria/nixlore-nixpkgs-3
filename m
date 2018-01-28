From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bombono gcc7
Date: Sun, 28 Jan 2018 22:30:46 +0000
Message-ID: <34293.r92068327@nixpkgs.nixlore.dev>
In-Reply-To: <34293@nixpkgs.nixlore.dev>
References: <34293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34293#pullrequestreview-92068327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34293)

Partial log (click to expand)
```
shrinking /nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4/bin/.mpeg2demux-wrapped
gzipping man pages under /nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4/bin 
patching script interpreter paths in /nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4
/nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4/share/bombono/resources/scons_authoring/menu_SConscript: interpreter directive changed from "/usr/bin/env python" to "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/bin/python"
/nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4/share/bombono/resources/scons_authoring/ADVD.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/87l8l9w3x8saxqz9sfcfw2i3jiilmxfi-python-2.7.14/bin/python"
/nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4/share/bombono/resources/frames/make_menu.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-bombono-1.2.4.drv-0 in /nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4...
/nix/store/9ggvvc93r8kn8inaqvvpaaidssf7jb5g-bombono-1.2.4
```
