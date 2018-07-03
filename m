From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Tue, 03 Jul 2018 02:26:02 +0000
Message-ID: <42824.c401993578@nixpkgs.nixlore.dev>
In-Reply-To: <42824@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#issuecomment-401993578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42824&attempt_id=287151c1-b068-4ace-a5fb-7e4ae4aafdf0)

Attempted: libfive

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01
shrinking /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01/bin/Studio
shrinking /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01/lib/libfive-guile.so
shrinking /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01/lib/libfive.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01/lib  /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01
checking for references to /build in /nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01...
postPatchMkspecs
/nix/store/1jvx3zp8yl6wlh4sia9ykws11p233yik-libfive-2018-07-01
```
