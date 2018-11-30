From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 03:06:23 +0000
Message-ID: <51263.c443075325@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443075325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=d887675a-c305-459f-b9ac-8d0f2d403e04)

Attempted: gsignond, libsignon-glib

Partial log (click to expand)
```
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6zjr1manjpsd1sff61vli6p9163462j-gsignond-1.2.0-dev/lib
patching script interpreter paths in /nix/store/b6zjr1manjpsd1sff61vli6p9163462j-gsignond-1.2.0-dev
checking for references to /build in /nix/store/b6zjr1manjpsd1sff61vli6p9163462j-gsignond-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/fmsms3zm2vbxs6zjyr25rk3j05qf09y2-gsignond-1.2.0-devdoc
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fmsms3zm2vbxs6zjyr25rk3j05qf09y2-gsignond-1.2.0-devdoc
checking for references to /build in /nix/store/fmsms3zm2vbxs6zjyr25rk3j05qf09y2-gsignond-1.2.0-devdoc...
/nix/store/mgbbkqdzcaibm86cpyyfn0z3iqnl7d4r-gsignond-1.2.0
/nix/store/2qmb6gn029zg85n1jllx0jlifswf0ga5-libsignon-glib-2.1
```
