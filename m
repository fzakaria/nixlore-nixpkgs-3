From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndp: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 12:06:55 +0000
Message-ID: <42003.c397270933@nixpkgs.nixlore.dev>
In-Reply-To: <42003@nixpkgs.nixlore.dev>
References: <42003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42003#issuecomment-397270933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42003&attempt_id=4f502d4a-2c19-4e33-8f2a-4bf21e1ad86a)

Attempted: libndp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7
shrinking /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7/bin/ndptool
shrinking /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7/lib/libndp.so.0.1.1
gzipping man pages under /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7/lib  /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7/bin
patching script interpreter paths in /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7
checking for references to /build in /nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7...
/nix/store/772l53fskv0f58v9bqlszf6ggymdzczf-libndp-1.7
```
