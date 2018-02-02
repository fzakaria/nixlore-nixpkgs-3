From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttwatch: 2017-12-31 -> 2018-02-01
Date: Fri, 02 Feb 2018 08:51:20 +0000
Message-ID: <34509.c362524121@nixpkgs.nixlore.dev>
In-Reply-To: <34509@nixpkgs.nixlore.dev>
References: <34509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34509#issuecomment-362524121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34509&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01/bin/ttbinmod
shrinking /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01/bin/ttbincnv
shrinking /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01/bin/ttwatchd
shrinking /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01/bin/ttwatch
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01/bin
patching script interpreter paths in /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01
/nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01/bin/ttbin2mysports: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01...
/nix/store/vs4f6x9fgmg9g7a76qdmkyhdm6ifimqn-ttwatch-2018-02-01
```
