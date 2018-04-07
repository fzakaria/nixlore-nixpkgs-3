From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clementine: provide free derivation by default
Date: Sat, 07 Apr 2018 09:55:01 +0000
Message-ID: <38513.c379457846@nixpkgs.nixlore.dev>
In-Reply-To: <38513@nixpkgs.nixlore.dev>
References: <38513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38513#issuecomment-379457846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38513&attempt_id=53f47a9a-2f65-4e17-8909-a591fdb114d6)

Attempted: clementine

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1
shrinking /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1/bin/clementine-tagreader
shrinking /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1/bin/clementine
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1/bin
patching script interpreter paths in /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1
checking for references to /tmp/nix-build-clementine-free-1.3.1.drv-0 in /nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1...
/nix/store/r7m7rnsp0dmpx24p5yjz6cbwq5kpf6z5-clementine-free-1.3.1
```
