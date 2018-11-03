From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump version librepcb-unstable: 2018-06-28 -> 2018-10-31
Date: Sat, 03 Nov 2018 12:59:58 +0000
Message-ID: <49559.c435586111@nixpkgs.nixlore.dev>
In-Reply-To: <49559@nixpkgs.nixlore.dev>
References: <49559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49559#issuecomment-435586111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49559&attempt_id=d1d4e93d-7789-42e1-ab34-1ef0344be814)

Attempted: librepcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031
shrinking /nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031/bin/librepcb
shrinking /nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031/bin/librepcb-cli
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031/bin
patching script interpreter paths in /nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031
checking for references to /build in /nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031...
postPatchMkspecs
postPatchMkspecs
/nix/store/473b5nlbs31yfmd8v4b09s65gdqipmlb-librepcb-20181031
```
