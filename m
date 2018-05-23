From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.1 -> 1.2
Date: Wed, 23 May 2018 04:26:03 +0000
Message-ID: <40962.c391216283@nixpkgs.nixlore.dev>
In-Reply-To: <40962@nixpkgs.nixlore.dev>
References: <40962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40962#issuecomment-391216283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40962&attempt_id=001e37af-7f3a-45d3-aaf1-2efe593255e6)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2
gzipping man pages under /nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2/bin
patching script interpreter paths in /nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2
/nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qdcj04rnk8kb34zjrfzg8gfgl6svfcr8-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2...
wrapping `/nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2/bin/pdd'...
/nix/store/wfiby1cd6dqwnr55ccph6qa4rdsr141x-pdd-1.2
```
