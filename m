From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.7p1 -> 7.9p1
Date: Sun, 21 Oct 2018 16:01:08 +0000
Message-ID: <48784.c431680790@nixpkgs.nixlore.dev>
In-Reply-To: <48784@nixpkgs.nixlore.dev>
References: <48784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48784#issuecomment-431680790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48784&attempt_id=d282458e-2f07-4a2c-b4ad-b2d0e2393064)

Attempted: openssh

Partial log (click to expand)
```
shrinking /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/bin/ssh-add
shrinking /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/bin/scp
shrinking /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/bin/ssh
gzipping man pages under /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/libexec  /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/bin
patching script interpreter paths in /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1
/nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1...
/nix/store/yva1x98c92gacij62050xwwri3hs7s12-openssh-7.9p1
```
