From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch shebang for macOS
Date: Fri, 27 Jul 2018 09:57:51 +0000
Message-ID: <44147.c408372336@nixpkgs.nixlore.dev>
In-Reply-To: <44147@nixpkgs.nixlore.dev>
References: <44147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44147#issuecomment-408372336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44147&attempt_id=bb4d0626-cbb8-4e0a-b3ca-a3d76a908b8c)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0
shrinking /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0/share/man/
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0/lib  /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0
checking for references to /build in /nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0...
/nix/store/4s39d04yfzir66bq253kxqsmdbgd1cj1-mpv-0.29.0
```
