From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: split outputs and run tests
Date: Fri, 27 Jul 2018 21:16:28 +0000
Message-ID: <44166.c408540906@nixpkgs.nixlore.dev>
In-Reply-To: <44166@nixpkgs.nixlore.dev>
References: <44166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44166#issuecomment-408540906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44166&attempt_id=1e95a0b9-2e2e-42db-88d2-cb56639b94d4)

Attempted: jq

Partial log (click to expand)
```
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3d8d7h7bzwk9818czc61d0rav3i5qbr-jq-1.5-lib/lib
patching script interpreter paths in /nix/store/y3d8d7h7bzwk9818czc61d0rav3i5qbr-jq-1.5-lib
checking for references to /build in /nix/store/y3d8d7h7bzwk9818czc61d0rav3i5qbr-jq-1.5-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/p48xyghams8bqszdrp62wsyzb27a5xkk-jq-1.5
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p48xyghams8bqszdrp62wsyzb27a5xkk-jq-1.5
checking for references to /build in /nix/store/p48xyghams8bqszdrp62wsyzb27a5xkk-jq-1.5...
running install tests
/nix/store/ar6k43g4yiz2f6hr4zl9lx336hikxdmg-jq-1.5-bin
```
