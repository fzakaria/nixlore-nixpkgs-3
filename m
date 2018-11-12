From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minixml: 2.9 -> 2.12
Date: Mon, 12 Nov 2018 22:44:54 +0000
Message-ID: <50288.c438055012@nixpkgs.nixlore.dev>
In-Reply-To: <50288@nixpkgs.nixlore.dev>
References: <50288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50288#issuecomment-438055012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50288&attempt_id=e54e77a8-8995-4306-aab9-3c401c581de5)

Attempted: minixml

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12
shrinking /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12/lib/libmxml.so.1.6
shrinking /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12/bin/mxmldoc
gzipping man pages under /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12/lib  /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12/bin
patching script interpreter paths in /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12
checking for references to /build in /nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12...
/nix/store/ca0bc3yzi8vw0c0z3ivn3027hxyzmpdp-mxml-2.12
```
