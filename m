From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.19 -> 4.0.20
Date: Mon, 19 Nov 2018 10:20:54 +0000
Message-ID: <50681.c439842803@nixpkgs.nixlore.dev>
In-Reply-To: <50681@nixpkgs.nixlore.dev>
References: <50681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50681#issuecomment-439842803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50681&attempt_id=32ab62dc-8ad1-4eba-9b96-4fb5d0396b9d)

Attempted: mtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin
patching script interpreter paths in /nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20...
/nix/store/4ksfarhi4bdai0nnlifnrpmgbrdzpvgw-mtools-4.0.20
```
