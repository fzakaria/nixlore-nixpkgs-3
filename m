From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 0.18.1 -> 0.18.2
Date: Thu, 16 Aug 2018 19:26:31 +0000
Message-ID: <45134.c413657813@nixpkgs.nixlore.dev>
In-Reply-To: <45134@nixpkgs.nixlore.dev>
References: <45134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45134#issuecomment-413657813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45134&attempt_id=682d1d95-5e04-48f3-bf5c-d02038695ab1)

Attempted: stellarium

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7cg2gmgfg33y8zkjlbkdix8h2np8skg-stellarium-0.18.2
shrinking /nix/store/p7cg2gmgfg33y8zkjlbkdix8h2np8skg-stellarium-0.18.2/bin/.stellarium-wrapped
gzipping man pages under /nix/store/p7cg2gmgfg33y8zkjlbkdix8h2np8skg-stellarium-0.18.2/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7cg2gmgfg33y8zkjlbkdix8h2np8skg-stellarium-0.18.2/bin
patching script interpreter paths in /nix/store/p7cg2gmgfg33y8zkjlbkdix8h2np8skg-stellarium-0.18.2
checking for references to /build in /nix/store/p7cg2gmgfg33y8zkjlbkdix8h2np8skg-stellarium-0.18.2...
postPatchMkspecs
```
