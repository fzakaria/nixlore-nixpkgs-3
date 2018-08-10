From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Fri, 10 Aug 2018 16:19:17 +0000
Message-ID: <44632.c412132795@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-412132795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=c63153e7-6b3c-4645-8449-d3f5a4077bc2)

Attempted: putty

Partial log (click to expand)
```
shrinking /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70/bin/puttygen
shrinking /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70/bin/psftp
shrinking /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70/bin/pscp
shrinking /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70/bin/plink
gzipping man pages under /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70/bin
patching script interpreter paths in /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70
checking for references to /build in /nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70...
/nix/store/z5v364za2z8gf5hwb2wcqq718za2dq2c-putty-0.70
```
