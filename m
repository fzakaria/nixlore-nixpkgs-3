From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslogs: use python3Packages
Date: Fri, 03 Aug 2018 18:06:34 +0000
Message-ID: <44420.c410332735@nixpkgs.nixlore.dev>
In-Reply-To: <44420@nixpkgs.nixlore.dev>
References: <44420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44420#issuecomment-410332735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44420&attempt_id=41f4ea02-161f-4f3d-8655-fa1b1dcc5f96)

Attempted: awslogs

Partial log (click to expand)
```
Successfully installed awslogs-0.10.0
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10/lib  /nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10/bin
patching script interpreter paths in /nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10
checking for references to /build in /nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10...
wrapping `/nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10/bin/awslogs'...
/nix/store/qnpd1yl5k1y1wiynjw9hzidr9rpp2v3l-awslogs-0.10
```
