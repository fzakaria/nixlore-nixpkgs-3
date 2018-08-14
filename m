From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.3 -> 1.3.1
Date: Tue, 14 Aug 2018 15:33:36 +0000
Message-ID: <45028.c412914700@nixpkgs.nixlore.dev>
In-Reply-To: <45028@nixpkgs.nixlore.dev>
References: <45028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45028#issuecomment-412914700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45028&attempt_id=57e921c8-39c3-47e5-952b-8198337847d4)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1
gzipping man pages under /nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1/bin
patching script interpreter paths in /nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1
/nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hpsfqcw18x66bq6175m1iq2wp7w90vi4-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1...
wrapping `/nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1/bin/pdd'...
/nix/store/r4mfph3zxl5m1bz5sx1vzqb3mzq8s2a6-pdd-1.3.1
```
