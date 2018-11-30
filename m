From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 30 Nov 2018 08:35:13 +0000
Message-ID: <51236.c443130499@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-443130499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51236&attempt_id=36c18c6c-5bf7-4f19-9a67-364ced2cb275)

Attempted: cht-sh

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a46spggj532wrhdixjc3bzvcvdsgrm8j-cht.sh-unstable-2018-11-02
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a46spggj532wrhdixjc3bzvcvdsgrm8j-cht.sh-unstable-2018-11-02/bin
patching script interpreter paths in /nix/store/a46spggj532wrhdixjc3bzvcvdsgrm8j-cht.sh-unstable-2018-11-02
/nix/store/a46spggj532wrhdixjc3bzvcvdsgrm8j-cht.sh-unstable-2018-11-02/bin/.cht.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a46spggj532wrhdixjc3bzvcvdsgrm8j-cht.sh-unstable-2018-11-02...
/nix/store/a46spggj532wrhdixjc3bzvcvdsgrm8j-cht.sh-unstable-2018-11-02
```
