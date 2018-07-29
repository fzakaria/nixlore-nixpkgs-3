From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.5 -> 0.5.9
Date: Sun, 29 Jul 2018 16:19:42 +0000
Message-ID: <44198.c408688553@nixpkgs.nixlore.dev>
In-Reply-To: <44198@nixpkgs.nixlore.dev>
References: <44198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44198#issuecomment-408688553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44198&attempt_id=c362ebd1-22f1-4661-88ce-67b65259c6f1)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/rbk2r2jrvdak2d85sis0m0fsy18ml9v7-sequeler-0.5.9/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/rbk2r2jrvdak2d85sis0m0fsy18ml9v7-sequeler-0.5.9
shrinking /nix/store/rbk2r2jrvdak2d85sis0m0fsy18ml9v7-sequeler-0.5.9/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbk2r2jrvdak2d85sis0m0fsy18ml9v7-sequeler-0.5.9/bin
patching script interpreter paths in /nix/store/rbk2r2jrvdak2d85sis0m0fsy18ml9v7-sequeler-0.5.9
checking for references to /build in /nix/store/rbk2r2jrvdak2d85sis0m0fsy18ml9v7-sequeler-0.5.9...
```
