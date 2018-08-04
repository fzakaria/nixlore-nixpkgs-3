From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 238 -> 239
Date: Sat, 04 Aug 2018 12:11:53 +0000
Message-ID: <44451.c410445285@nixpkgs.nixlore.dev>
In-Reply-To: <44451@nixpkgs.nixlore.dev>
References: <44451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44451#issuecomment-410445285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44451&attempt_id=dd31d4b7-20c6-43bf-b50a-f8a2d71b6064)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/g8lb4gvm2m06ypadyyay4xkk8rx37qnv-systemd-239-man/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g8lb4gvm2m06ypadyyay4xkk8rx37qnv-systemd-239-man
checking for references to /build in /nix/store/g8lb4gvm2m06ypadyyay4xkk8rx37qnv-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/847k4km0585vwiilik042r8qx7nxqxsz-systemd-239-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/847k4km0585vwiilik042r8qx7nxqxsz-systemd-239-dev/lib
patching script interpreter paths in /nix/store/847k4km0585vwiilik042r8qx7nxqxsz-systemd-239-dev
checking for references to /build in /nix/store/847k4km0585vwiilik042r8qx7nxqxsz-systemd-239-dev...
/nix/store/52whvq4c7ca73b18zlxi75qz36zcz4lq-systemd-239
```
