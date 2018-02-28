From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnef: 1.4.15 -> 1.4.17
Date: Wed, 28 Feb 2018 05:02:03 +0000
Message-ID: <36060.c369122412@nixpkgs.nixlore.dev>
In-Reply-To: <36060@nixpkgs.nixlore.dev>
References: <36060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36060#issuecomment-369122412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36060&attempt_id=c78dc9d9-af46-4e07-9a2b-a86b79bec3a9)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-tnef-1.4.17.drv-0/source'
make[1]: Leaving directory '/tmp/nix-build-tnef-1.4.17.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ggbdpmwgrbzr50ck27qh6pd82f2hapd8-tnef-1.4.17
shrinking /nix/store/ggbdpmwgrbzr50ck27qh6pd82f2hapd8-tnef-1.4.17/bin/tnef
gzipping man pages under /nix/store/ggbdpmwgrbzr50ck27qh6pd82f2hapd8-tnef-1.4.17/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggbdpmwgrbzr50ck27qh6pd82f2hapd8-tnef-1.4.17/bin 
patching script interpreter paths in /nix/store/ggbdpmwgrbzr50ck27qh6pd82f2hapd8-tnef-1.4.17
checking for references to /tmp/nix-build-tnef-1.4.17.drv-0 in /nix/store/ggbdpmwgrbzr50ck27qh6pd82f2hapd8-tnef-1.4.17...
```
