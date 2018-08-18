From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 0.26.0 -> 0.26.6 (security, fixes)
Date: Sat, 18 Aug 2018 11:24:47 +0000
Message-ID: <45298.c414051237@nixpkgs.nixlore.dev>
In-Reply-To: <45298@nixpkgs.nixlore.dev>
References: <45298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45298#issuecomment-414051237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45298&attempt_id=987946de-7968-4639-a8a9-d9a421510287)

Attempted: libgit2

Partial log (click to expand)
```
-- Installing: /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6/include/git2/annotated_commit.h
-- Installing: /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6/include/git2.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6
shrinking /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6/lib/libgit2.so.0.26.6
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6/lib
patching script interpreter paths in /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6
checking for references to /build in /nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6...
/nix/store/7320a3m72r0jbd8dp51gal673d4s75qr-libgit2-0.26.6
```
