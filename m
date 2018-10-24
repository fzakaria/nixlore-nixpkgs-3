From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 11.3.0 -> 11.3.1
Date: Wed, 24 Oct 2018 14:30:19 +0000
Message-ID: <49008.c432681305@nixpkgs.nixlore.dev>
In-Reply-To: <49008@nixpkgs.nixlore.dev>
References: <49008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49008#issuecomment-432681305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49008&attempt_id=1acb594d-e16e-44de-96a3-9eab1a1fda68)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v19xh30kar6a5g1akii5pdcba7djshfi-ntl-11.3.1
shrinking /nix/store/v19xh30kar6a5g1akii5pdcba7djshfi-ntl-11.3.1/lib/libntl.so.39.0.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v19xh30kar6a5g1akii5pdcba7djshfi-ntl-11.3.1/lib
patching script interpreter paths in /nix/store/v19xh30kar6a5g1akii5pdcba7djshfi-ntl-11.3.1
checking for references to /build in /nix/store/v19xh30kar6a5g1akii5pdcba7djshfi-ntl-11.3.1...
/nix/store/v19xh30kar6a5g1akii5pdcba7djshfi-ntl-11.3.1
```
