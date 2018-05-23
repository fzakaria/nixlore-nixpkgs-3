From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix libunwind detection by fixing use of lib.optional
Date: Wed, 23 May 2018 14:42:08 +0000
Message-ID: <40994.c391372972@nixpkgs.nixlore.dev>
In-Reply-To: <40994@nixpkgs.nixlore.dev>
References: <40994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40994#issuecomment-391372972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40994&attempt_id=2ce602f1-85e0-4703-acd0-8e2d6a467328)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22
shrinking /nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22/bin/strace
gzipping man pages under /nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22/bin
patching script interpreter paths in /nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22
/nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
/nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22...
/nix/store/wgjn46wwj7b0rgvpgcgb1xs0jdw1vgy2-strace-4.22
```
