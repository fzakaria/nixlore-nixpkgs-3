From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.5 -> 1.47.6
Date: Fri, 09 Mar 2018 16:12:39 +0000
Message-ID: <36593.c371858496@nixpkgs.nixlore.dev>
In-Reply-To: <36593@nixpkgs.nixlore.dev>
References: <36593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36593#issuecomment-371858496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36593&attempt_id=719e42ea-ff8d-4432-8c1c-dfd61113f45b)

Partial log (click to expand)
```
mkdir -p -- /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6/share/man/el/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6
shrinking /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6/share/man/
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6/lib  /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6/bin
patching script interpreter paths in /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6
checking for references to /build in /nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6...
/nix/store/wjdzh99mv3czmq1mkakg2abhhgkxmyr0-help2man-1.47.6
```
