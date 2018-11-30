From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 30 Nov 2018 21:56:12 +0000
Message-ID: <51236.c443351704@nixpkgs.nixlore.dev>
In-Reply-To: <51236@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#issuecomment-443351704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51236&attempt_id=fa0fc2c5-d4a9-4b55-9f07-c284276a40f0)

Attempted: cht-sh

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/di34ck27ayi4f5z9yfz8019ykkwfvg4y-cht.sh-unstable-2018-11-02
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/di34ck27ayi4f5z9yfz8019ykkwfvg4y-cht.sh-unstable-2018-11-02/bin
patching script interpreter paths in /nix/store/di34ck27ayi4f5z9yfz8019ykkwfvg4y-cht.sh-unstable-2018-11-02
/nix/store/di34ck27ayi4f5z9yfz8019ykkwfvg4y-cht.sh-unstable-2018-11-02/bin/.cht.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/az8gqspcfqr3fdhkscz60qhjnxdh5ggs-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/di34ck27ayi4f5z9yfz8019ykkwfvg4y-cht.sh-unstable-2018-11-02...
/nix/store/di34ck27ayi4f5z9yfz8019ykkwfvg4y-cht.sh-unstable-2018-11-02
```
