From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 04:16:29 +0000
Message-ID: <39790.c385595385@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385595385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=f4b6ab79-eb02-4e34-a813-8baa72269fac)

Attempted: dejagnu, dirmngr, inetutils, moe

Partial log (click to expand)
```
shrinking /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/libexec/tftpd
shrinking /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/libexec/uucpd
shrinking /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/libexec/telnetd
shrinking /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/libexec/ftpd
shrinking /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/libexec/talkd
gzipping man pages under /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/libexec  /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4/bin
patching script interpreter paths in /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4
checking for references to /build in /nix/store/xh18wscpyd5p7nv3xbc43z4ni80j48zg-inetutils-1.9.4...
```
