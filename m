From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-junit-report: init at 2018-06-14 (385fac0ce9a)
Date: Sat, 27 Oct 2018 13:33:17 +0000
Message-ID: <48318.c433620607@nixpkgs.nixlore.dev>
In-Reply-To: <48318@nixpkgs.nixlore.dev>
References: <48318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48318#issuecomment-433620607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48318&attempt_id=37836af2-7299-46f0-8d4e-83ba0b4d40b4)

Attempted: go-junit-report

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/88glbppbvwj574jb8p3gkc7sqr9zrb2i-go-junit-report-unstable-2018-06-14-bin
shrinking /nix/store/88glbppbvwj574jb8p3gkc7sqr9zrb2i-go-junit-report-unstable-2018-06-14-bin/bin/go-junit-report
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/88glbppbvwj574jb8p3gkc7sqr9zrb2i-go-junit-report-unstable-2018-06-14-bin/bin
patching script interpreter paths in /nix/store/88glbppbvwj574jb8p3gkc7sqr9zrb2i-go-junit-report-unstable-2018-06-14-bin
checking for references to /build in /nix/store/88glbppbvwj574jb8p3gkc7sqr9zrb2i-go-junit-report-unstable-2018-06-14-bin...
cannot find section .dynamic
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/88glbppbvwj574jb8p3gkc7sqr9zrb2i-go-junit-report-unstable-2018-06-14-bin
```
