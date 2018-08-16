From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofer: 1.3.2 -> 1.3.3
Date: Thu, 16 Aug 2018 19:33:42 +0000
Message-ID: <45138.c413659738@nixpkgs.nixlore.dev>
In-Reply-To: <45138@nixpkgs.nixlore.dev>
References: <45138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45138#issuecomment-413659738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45138&attempt_id=75269736-2181-40c7-8df3-acbddb2107b4)

Attempted: spoofer

Partial log (click to expand)
```
make[2]: Leaving directory '/build/spoofer-1.3.3'
make[1]: Leaving directory '/build/spoofer-1.3.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdpyg77w117jpnadblawb3kzcbnimq57-spoofer-1.3.3
shrinking /nix/store/bdpyg77w117jpnadblawb3kzcbnimq57-spoofer-1.3.3/bin/spoofer-prober
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdpyg77w117jpnadblawb3kzcbnimq57-spoofer-1.3.3/bin
patching script interpreter paths in /nix/store/bdpyg77w117jpnadblawb3kzcbnimq57-spoofer-1.3.3
checking for references to /build in /nix/store/bdpyg77w117jpnadblawb3kzcbnimq57-spoofer-1.3.3...
/nix/store/bdpyg77w117jpnadblawb3kzcbnimq57-spoofer-1.3.3
```
