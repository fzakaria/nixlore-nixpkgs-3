From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 1.82 -> 1.83
Date: Sun, 08 Apr 2018 01:18:43 +0000
Message-ID: <38583.c379511092@nixpkgs.nixlore.dev>
In-Reply-To: <38583@nixpkgs.nixlore.dev>
References: <38583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38583#issuecomment-379511092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38583&attempt_id=309b0447-2aad-4d31-80b0-362cf87bf411)

Attempted: cppcheck

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn6i6666ycq08d8ha5h32bn3ws9drs9d-cppcheck-1.83/bin
patching script interpreter paths in /nix/store/xn6i6666ycq08d8ha5h32bn3ws9drs9d-cppcheck-1.83
checking for references to /build in /nix/store/xn6i6666ycq08d8ha5h32bn3ws9drs9d-cppcheck-1.83...
shrinking RPATHs of ELF executables and libraries in /nix/store/3w469l4qq5j3v048xscpg5njcb27ir4p-cppcheck-1.83-man
gzipping man pages under /nix/store/3w469l4qq5j3v048xscpg5njcb27ir4p-cppcheck-1.83-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/3w469l4qq5j3v048xscpg5njcb27ir4p-cppcheck-1.83-man
checking for references to /build in /nix/store/3w469l4qq5j3v048xscpg5njcb27ir4p-cppcheck-1.83-man...
/nix/store/xn6i6666ycq08d8ha5h32bn3ws9drs9d-cppcheck-1.83
```
