From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: 2.0.0 -> 2.0.1
Date: Fri, 17 Aug 2018 11:14:30 +0000
Message-ID: <45240.c413834128@nixpkgs.nixlore.dev>
In-Reply-To: <45240@nixpkgs.nixlore.dev>
References: <45240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45240#issuecomment-413834128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45240&attempt_id=b7636648-37c7-48b6-9440-292670b238e7)

Attempted: clipster

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1/bin
patching script interpreter paths in /nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1
/nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1/bin/clipster: interpreter directive changed from "/usr/bin/python3" to "/nix/store/4p6hmw2nzmpqvli66fr5lpywsba713ax-python3-3.6.6-env/bin/python3"
checking for references to /build in /nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1...
Wrapping program /nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1/bin/clipster
/nix/store/j4fjlrrzahd5h1mihdxdxj85qfkk4jm8-clipster-2.0.1
```
