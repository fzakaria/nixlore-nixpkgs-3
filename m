From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.23 -> 4.24
Date: Thu, 16 Aug 2018 13:20:34 +0000
Message-ID: <45115.c413542989@nixpkgs.nixlore.dev>
In-Reply-To: <45115@nixpkgs.nixlore.dev>
References: <45115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45115#issuecomment-413542989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45115&attempt_id=c8cf60ae-8951-4389-89cb-89e18b1abf53)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24
shrinking /nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24/bin/strace
gzipping man pages under /nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24/bin
patching script interpreter paths in /nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24
/nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/zkw0jd6fnsm56zsb4w68d11vvgg9s4ns-perl-5.24.4/bin/perl"
checking for references to /build in /nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24...
/nix/store/0nyzc16a79rmggnddgjb1i8k4qibr73x-strace-4.24
```
