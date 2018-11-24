From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.20 -> 4.0.21
Date: Sat, 24 Nov 2018 20:12:22 +0000
Message-ID: <50993.c441392687@nixpkgs.nixlore.dev>
In-Reply-To: <50993@nixpkgs.nixlore.dev>
References: <50993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50993#issuecomment-441392687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50993&attempt_id=3df02ee6-cb1c-4428-877a-70e0bed63d2f)

Attempted: mtools

Partial log (click to expand)
```
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin
patching script interpreter paths in /nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/mxc47qcq52fgby558v1hzkq7wlhrbwg5-mtools-4.0.21
```
