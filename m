From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add some substitutions for the ip calls in ManagedRoutes. Fixes #45022
Date: Tue, 21 Aug 2018 12:30:37 +0000
Message-ID: <45391.c414657060@nixpkgs.nixlore.dev>
In-Reply-To: <45391@nixpkgs.nixlore.dev>
References: <45391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45391#issuecomment-414657060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45391&attempt_id=0a518e9a-2479-436a-86f5-4aae5f884ea9)

Attempted: zerotierone

Partial log (click to expand)
```
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6x83hawvqlprr6b4w58r8vhcsykgmmm-zerotierone-1.2.12/bin
patching script interpreter paths in /nix/store/c6x83hawvqlprr6b4w58r8vhcsykgmmm-zerotierone-1.2.12
checking for references to /build in /nix/store/c6x83hawvqlprr6b4w58r8vhcsykgmmm-zerotierone-1.2.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/2bnv19r57r17a2xaixk9aj5ydkz11mk6-zerotierone-1.2.12-man
gzipping man pages under /nix/store/2bnv19r57r17a2xaixk9aj5ydkz11mk6-zerotierone-1.2.12-man/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2bnv19r57r17a2xaixk9aj5ydkz11mk6-zerotierone-1.2.12-man
checking for references to /build in /nix/store/2bnv19r57r17a2xaixk9aj5ydkz11mk6-zerotierone-1.2.12-man...
/nix/store/c6x83hawvqlprr6b4w58r8vhcsykgmmm-zerotierone-1.2.12
```
