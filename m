From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccrypt: 1.10 -> 1.11
Date: Thu, 09 Aug 2018 02:12:12 +0000
Message-ID: <44794.c411614557@nixpkgs.nixlore.dev>
In-Reply-To: <44794@nixpkgs.nixlore.dev>
References: <44794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44794#issuecomment-411614557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44794&attempt_id=514388ee-977f-48da-be6b-0c09918d5418)

Attempted: ccrypt

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-ccrypt-1.11.drv-0/ccrypt-1.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11
shrinking /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11/bin/ccguess
shrinking /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11/bin/ccrypt
gzipping man pages under /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11/bin 
patching script interpreter paths in /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11
checking for references to /tmp/nix-build-ccrypt-1.11.drv-0 in /nix/store/pa6nj1i8awinmhkn581mjipxr71rn1d6-ccrypt-1.11...
```
