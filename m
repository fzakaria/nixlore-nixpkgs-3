From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Mon, 12 Nov 2018 10:17:06 +0000
Message-ID: <50246.c437827030@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437827030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50246&attempt_id=13c1b989-ad30-4f4e-afb3-e5b5df2000a7)

Attempted: libredirect

Partial log (click to expand)
```
'libredirect.so' -> '/nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0/lib/libredirect.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0
shrinking /nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0/lib/libredirect.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0/lib
patching script interpreter paths in /nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0
checking for references to /build in /nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0...
running install tests
/nix/store/mx43z123cf2pa3g0pnpnjh8axi1lmq94-libredirect-0
```
