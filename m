From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix libunwind detection by fixing use of lib.optional
Date: Wed, 23 May 2018 14:43:53 +0000
Message-ID: <40994.c391373643@nixpkgs.nixlore.dev>
In-Reply-To: <40994@nixpkgs.nixlore.dev>
References: <40994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40994#issuecomment-391373643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40994&attempt_id=f5269203-ab34-4379-a207-d793c57be92c)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22
shrinking /nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22/bin/strace
gzipping man pages under /nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22/bin
patching script interpreter paths in /nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22
/nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/lind05r5ydb20phsj39zf7kyjkavwj02-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22...
/nix/store/8cikkrw7b3zs949jcdwp9fqcsl47nbv0-strace-4.22
```
