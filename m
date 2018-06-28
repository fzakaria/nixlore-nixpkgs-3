From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 2.7 -> 2.7.1
Date: Thu, 28 Jun 2018 21:13:48 +0000
Message-ID: <42726.c401175309@nixpkgs.nixlore.dev>
In-Reply-To: <42726@nixpkgs.nixlore.dev>
References: <42726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42726#issuecomment-401175309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42726&attempt_id=12e76391-2b13-46b7-a313-66e6debd76bb)

Attempted: bison2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1
shrinking /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1/bin/bison
gzipping man pages under /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1/lib  /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1/bin
patching script interpreter paths in /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1
/nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1...
/nix/store/y4mnlnqnp2hkvgdyqbd2p5k5n8w0v5z8-bison-2.7.1
```
