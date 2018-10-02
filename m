From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.11-c -> 2.12.c
Date: Tue, 02 Oct 2018 18:04:37 +0000
Message-ID: <47674.c426373501@nixpkgs.nixlore.dev>
In-Reply-To: <47674@nixpkgs.nixlore.dev>
References: <47674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47674#issuecomment-426373501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47674&attempt_id=066fb0ea-a79c-4f82-977a-e89ac5b9b3e2)

Attempted: i3lock-color

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c
shrinking /nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c/bin/i3lock-color
gzipping man pages under /nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c/bin
patching script interpreter paths in /nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c
checking for references to /build in /nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c...
/nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c
```
