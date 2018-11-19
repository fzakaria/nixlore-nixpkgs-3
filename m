From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libversion: 2.7.0 -> 2.8.1
Date: Mon, 19 Nov 2018 11:16:26 +0000
Message-ID: <50705.c439858409@nixpkgs.nixlore.dev>
In-Reply-To: <50705@nixpkgs.nixlore.dev>
References: <50705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50705#issuecomment-439858409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50705&attempt_id=65fb17b2-f28f-4c41-a165-a48d511051a0)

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
