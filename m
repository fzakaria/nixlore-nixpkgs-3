From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/triggerhappy: add module for triggerhappy hotkey daemon
Date: Mon, 08 Oct 2018 18:57:24 +0000
Message-ID: <45109.c427943523@nixpkgs.nixlore.dev>
In-Reply-To: <45109@nixpkgs.nixlore.dev>
References: <45109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45109#issuecomment-427943523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45109&attempt_id=7cfedba9-6977-45e1-9b59-b8d63727c9cc)

Attempted: triggerhappy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0
shrinking /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0/bin/th-cmd
shrinking /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0/bin/thd
gzipping man pages under /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0/bin
patching script interpreter paths in /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0
checking for references to /build in /nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0...
/nix/store/kqlkn85f312kklnppvx21spkl5kg6zx6-triggerhappy-0.5.0
```
