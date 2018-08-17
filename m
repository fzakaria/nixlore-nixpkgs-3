From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.6 -> 2.6.7
Date: Fri, 17 Aug 2018 05:13:20 +0000
Message-ID: <45188.c413759570@nixpkgs.nixlore.dev>
In-Reply-To: <45188@nixpkgs.nixlore.dev>
References: <45188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45188#issuecomment-413759570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45188&attempt_id=4a2fccf5-f0a5-437d-8589-f236cce8c0f6)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cpd8bvqagh6bk4kmjb9684kk2vmfd7yw-lynis-2.6.7
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cpd8bvqagh6bk4kmjb9684kk2vmfd7yw-lynis-2.6.7/bin
patching script interpreter paths in /nix/store/cpd8bvqagh6bk4kmjb9684kk2vmfd7yw-lynis-2.6.7
/nix/store/cpd8bvqagh6bk4kmjb9684kk2vmfd7yw-lynis-2.6.7/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cpd8bvqagh6bk4kmjb9684kk2vmfd7yw-lynis-2.6.7...
/nix/store/cpd8bvqagh6bk4kmjb9684kk2vmfd7yw-lynis-2.6.7
```
