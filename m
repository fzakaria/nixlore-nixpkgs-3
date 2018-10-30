From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bison: 3.1 -> 3.2.1
Date: Tue, 30 Oct 2018 13:57:51 +0000
Message-ID: <49454.c434311113@nixpkgs.nixlore.dev>
In-Reply-To: <49454@nixpkgs.nixlore.dev>
References: <49454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49454#issuecomment-434311113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49454&attempt_id=b0cb95b7-4d37-4b13-a8de-51e3dcb3e57a)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2
shrinking /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2/bin/bison
gzipping man pages under /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2/share/man/
strip is /nix/store/v5mkwrxj468ixmr4d9lf4dwigsi3gdhj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2/lib  /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2/bin
patching script interpreter paths in /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2
/nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/056rnrmqfii3g9bzrpr7knq2blq4n2nn-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2...
/nix/store/8c0c2w6j4w4xc80rcqkm272bdnqn8b15-bison-3.2
```
