From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vde2: musl patch
Date: Mon, 26 Mar 2018 00:05:57 +0000
Message-ID: <37816.c376014804@nixpkgs.nixlore.dev>
In-Reply-To: <37816@nixpkgs.nixlore.dev>
References: <37816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37816#issuecomment-376014804
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37816&attempt_id=b8c27429-f1f6-4786-8d84-b31d2008dab6)

Attempted: vde2

Partial log (click to expand)
```
shrinking /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/lib/libvdesnmp.so.0.0.1
shrinking /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/lib/libvdemgmt.so.0.0.1
gzipping man pages under /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/lib  /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/libexec  /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/bin  /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/sbin
patching script interpreter paths in /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2
/nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/lib/python2.7/site-packages/VdePlug.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/xgnn5sg4d86d4ip7frpp3fp5gmh298wi-python-2.7.14/bin/python"
checking for references to /build in /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2...
moving /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/sbin/* to /nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2/bin
/nix/store/0mb6rs6bhxl5k4m5s4qvcqbck6gz5v0g-vde2-2.3.2
```
