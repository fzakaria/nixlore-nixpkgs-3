From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.6.0 -> 10.7.0
Date: Fri, 03 Aug 2018 02:04:58 +0000
Message-ID: <44153.c410121952@nixpkgs.nixlore.dev>
In-Reply-To: <44153@nixpkgs.nixlore.dev>
References: <44153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44153#issuecomment-410121952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44153&attempt_id=b5b1cb6b-75c2-437f-ac3c-8bd3a53b7cdb)

Attempted: nodejs-10_x

Partial log (click to expand)
```
└───────────────────────────────────────────────────────────────┘
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0
shrinking /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0/bin/node
gzipping man pages under /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0/lib  /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0/bin
patching script interpreter paths in /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0
checking for references to /build in /nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0...
/nix/store/qfl494qpdqmlifzzy42afrrggniyp2wm-nodejs-10.7.0
```
