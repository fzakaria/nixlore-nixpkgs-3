From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libversion: 2.7.0 -> 2.8.1; py-libversion: 1.0.0 -> 1.1.2
Date: Wed, 31 Oct 2018 03:27:50 +0000
Message-ID: <49502.c434548596@nixpkgs.nixlore.dev>
In-Reply-To: <49502@nixpkgs.nixlore.dev>
References: <49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49502#issuecomment-434548596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49502&attempt_id=fb895aa0-3871-4e6c-9512-1de89ce5a016)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1
shrinking /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1/bin/version_compare
shrinking /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1/lib/libversion.so.0.1.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1/lib  /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1/bin
patching script interpreter paths in /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1
checking for references to /build in /nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1...
/nix/store/xzqh0a5cbhr10pv6dw72cz693lvnhy3h-libversion-2.8.1
```
