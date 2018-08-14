From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.3 -> 1.3.1
Date: Tue, 14 Aug 2018 15:33:50 +0000
Message-ID: <45028.c412914774@nixpkgs.nixlore.dev>
In-Reply-To: <45028@nixpkgs.nixlore.dev>
References: <45028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45028#issuecomment-412914774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45028&attempt_id=e5c9fa2a-84bf-437b-ac17-ca79269ab76f)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1
gzipping man pages under /nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1/bin
patching script interpreter paths in /nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1
/nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1...
wrapping `/nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1/bin/pdd'...
/nix/store/iizxgpw4x12gl0qv7zw8p845lm86nc9x-pdd-1.3.1
```
