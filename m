From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.34 -> 5.35
Date: Fri, 19 Oct 2018 15:00:59 +0000
Message-ID: <48713.c431393120@nixpkgs.nixlore.dev>
In-Reply-To: <48713@nixpkgs.nixlore.dev>
References: <48713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48713#issuecomment-431393120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48713&attempt_id=f32a9273-2581-4a21-aab0-665a0398be53)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35
shrinking /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35/bin/file
shrinking /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35/lib  /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35/bin
patching script interpreter paths in /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35
checking for references to /build in /nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35...
/nix/store/hns07z2sisnxpnpqmi61br92ri128f12-file-5.35
```
