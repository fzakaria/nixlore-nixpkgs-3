From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.20.20 -> 0.20.21
Date: Mon, 20 Aug 2018 12:40:27 +0000
Message-ID: <45377.c414302768@nixpkgs.nixlore.dev>
In-Reply-To: <45377@nixpkgs.nixlore.dev>
References: <45377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45377#issuecomment-414302768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45377&attempt_id=e5d89d99-c83b-4f64-b588-61b72e4b0553)

Attempted: mpd

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21
shrinking /nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21/bin/mpd
gzipping man pages under /nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21/bin
patching script interpreter paths in /nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21
checking for references to /build in /nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21...
/nix/store/mhjgf0m3d974rmmy863vzapk9pr39rff-mpd-0.20.21
```
