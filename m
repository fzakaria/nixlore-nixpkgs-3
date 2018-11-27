From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.31.1 -> 3.31.2
Date: Tue, 27 Nov 2018 21:23:00 +0000
Message-ID: <51074.c442222033@nixpkgs.nixlore.dev>
In-Reply-To: <51074@nixpkgs.nixlore.dev>
References: <51074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51074#issuecomment-442222033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51074&attempt_id=9465ceb9-07c2-40a5-a0cf-b1a7a023214c)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.31.2
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sgyh1nnvdl5xwfpn8ig8is7vv4c5d6mm-Mopidy-Iris-3.31.2
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgyh1nnvdl5xwfpn8ig8is7vv4c5d6mm-Mopidy-Iris-3.31.2/lib
patching script interpreter paths in /nix/store/sgyh1nnvdl5xwfpn8ig8is7vv4c5d6mm-Mopidy-Iris-3.31.2
/nix/store/sgyh1nnvdl5xwfpn8ig8is7vv4c5d6mm-Mopidy-Iris-3.31.2/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/sgyh1nnvdl5xwfpn8ig8is7vv4c5d6mm-Mopidy-Iris-3.31.2...
/nix/store/sgyh1nnvdl5xwfpn8ig8is7vv4c5d6mm-Mopidy-Iris-3.31.2
```
