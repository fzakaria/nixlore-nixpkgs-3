From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.5 -> 3.1
Date: Fri, 31 Aug 2018 06:14:36 +0000
Message-ID: <45843.c417563075@nixpkgs.nixlore.dev>
In-Reply-To: <45843@nixpkgs.nixlore.dev>
References: <45843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45843#issuecomment-417563075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45843&attempt_id=6f5d8cc4-2619-41a9-93e5-ed100e89d652)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1
shrinking /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1/bin/bison
gzipping man pages under /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1/share/man/
strip is /nix/store/w6b38w7c74b34hp7nf6spsjwzq66dn0r-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1/lib  /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1/bin
patching script interpreter paths in /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1
/nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1
/nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/cj0waazdki4xi37ama5s8znd8n850x9a-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i4iaap4vyxrymacvwy1fpy9xf52qgc9r-bison-3.1...
```
