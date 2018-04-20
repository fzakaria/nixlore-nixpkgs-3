From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable some imake builds on darwin
Date: Fri, 20 Apr 2018 06:36:16 +0000
Message-ID: <39173.c382994910@nixpkgs.nixlore.dev>
In-Reply-To: <39173@nixpkgs.nixlore.dev>
References: <39173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39173#issuecomment-382994910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39173&attempt_id=e66264d3-2f2e-42c3-98b7-3e138593baf3)

Attempted: xorg.xorgcffiles, xskat, oneko, Xaw3d, gv, xsok

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8406ry2rv0pzbv0840v7khmglwz3lrrc-gv-3.7.4/bin
patching script interpreter paths in /nix/store/8406ry2rv0pzbv0840v7khmglwz3lrrc-gv-3.7.4
/nix/store/8406ry2rv0pzbv0840v7khmglwz3lrrc-gv-3.7.4/bin/gv-update-userconfig: interpreter directive changed from " /usr/bin/perl" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl"
/nix/store/0h83p7wskip2d39qzsfz4ddpn7i0yjx6-xorg-cf-files-1.0.6
/nix/store/zsd9jlhnj31affm2bzf0pkhjfdn75vnh-xskat-4.0
/nix/store/3pl3ksn76fvrwlfqcsf0cma7izg17s1k-oneko-1.2.5
/nix/store/hlv6ffrfyb4a5iaaz1g640k8srq430kp-Xaw3d-1.6.2
/nix/store/8406ry2rv0pzbv0840v7khmglwz3lrrc-gv-3.7.4
/nix/store/rz4brxmi8ks2qym7ah1bpvgryk2s3qsr-xsok-1.02
```
