From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: drop
Date: Wed, 07 Nov 2018 22:06:03 +0000
Message-ID: <49889.c436795032@nixpkgs.nixlore.dev>
In-Reply-To: <49889@nixpkgs.nixlore.dev>
References: <49889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49889#issuecomment-436795032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49889&attempt_id=5b3f3da0-6ac5-42fc-8800-a65a83c15ef9)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/bin/lollypop
Wrapping program /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/lib  /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/libexec  /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/bin
patching script interpreter paths in /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611
checking for references to /build in /nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611...
wrapping `/nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/bin/.lollypop-wrapped'...
wrapping `/nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611/bin/.lollypop-cli-wrapped'...
/nix/store/qmcw6d0s0dfhqxrdr5ldg862fhgyfa5s-lollypop-0.9.611
```
