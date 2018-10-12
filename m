From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.19 -> 2.20
Date: Fri, 12 Oct 2018 20:52:44 +0000
Message-ID: <47770.c429458845@nixpkgs.nixlore.dev>
In-Reply-To: <47770@nixpkgs.nixlore.dev>
References: <47770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47770#issuecomment-429458845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47770&attempt_id=9b577ccf-5b65-45e5-9770-03c21d8c94bf)

Attempted: udisks2

Partial log (click to expand)
```
checking for references to /build in /nix/store/x272m62rp4ld2azlq8qmr4sjpy5klkdc-udisks-2.8.1-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/pyrvm2b2is98q9v2dqwfgkzc7kqp59x6-udisks-2.8.1-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pyrvm2b2is98q9v2dqwfgkzc7kqp59x6-udisks-2.8.1-dev/lib
patching script interpreter paths in /nix/store/pyrvm2b2is98q9v2dqwfgkzc7kqp59x6-udisks-2.8.1-dev
checking for references to /build in /nix/store/pyrvm2b2is98q9v2dqwfgkzc7kqp59x6-udisks-2.8.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/jbfk2dkiy97lz31x3d6z9k84zhqg22d3-udisks-2.8.1-devdoc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jbfk2dkiy97lz31x3d6z9k84zhqg22d3-udisks-2.8.1-devdoc
checking for references to /build in /nix/store/jbfk2dkiy97lz31x3d6z9k84zhqg22d3-udisks-2.8.1-devdoc...
```
