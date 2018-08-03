From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: add nfs and smb support
Date: Fri, 03 Aug 2018 18:54:11 +0000
Message-ID: <43934.c410345082@nixpkgs.nixlore.dev>
In-Reply-To: <43934@nixpkgs.nixlore.dev>
References: <43934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43934#issuecomment-410345082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43934&attempt_id=fadbd34e-99f2-472f-b604-51f8892a5092)

Attempted: mpd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20
shrinking /nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20/bin/mpd
gzipping man pages under /nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20/bin
patching script interpreter paths in /nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20
checking for references to /build in /nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20...
/nix/store/rlpfz72l8y3hb02w94vd4pb0dwgcq99l-mpd-0.20.20
```
