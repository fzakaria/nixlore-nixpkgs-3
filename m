From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iam-authenticator: init at 2018-07-29
Date: Fri, 10 Aug 2018 08:50:19 +0000
Message-ID: <44863.c412019966@nixpkgs.nixlore.dev>
In-Reply-To: <44863@nixpkgs.nixlore.dev>
References: <44863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44863#issuecomment-412019966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44863&attempt_id=885277ac-f407-4e94-8c2a-80f15f5a96cd)

Attempted: aws-iam-authenticator

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l5zfi63izrccyas872qmk2vvnkxp3ivg-aws-iam-authenticator-2018-07-29-bin
shrinking /nix/store/l5zfi63izrccyas872qmk2vvnkxp3ivg-aws-iam-authenticator-2018-07-29-bin/bin/aws-iam-authenticator
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5zfi63izrccyas872qmk2vvnkxp3ivg-aws-iam-authenticator-2018-07-29-bin/bin
patching script interpreter paths in /nix/store/l5zfi63izrccyas872qmk2vvnkxp3ivg-aws-iam-authenticator-2018-07-29-bin
checking for references to /build in /nix/store/l5zfi63izrccyas872qmk2vvnkxp3ivg-aws-iam-authenticator-2018-07-29-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/l5zfi63izrccyas872qmk2vvnkxp3ivg-aws-iam-authenticator-2018-07-29-bin
```
