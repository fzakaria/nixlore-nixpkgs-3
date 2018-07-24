From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Tue, 24 Jul 2018 21:06:41 +0000
Message-ID: <43976.c407552309@nixpkgs.nixlore.dev>
In-Reply-To: <43976@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#issuecomment-407552309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43976&attempt_id=fa4751ac-c6f9-4aaf-a30e-a120d523842e)

Attempted: sieve-connect

Partial log (click to expand)
```
build flags: SHELL=/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/bash
sed <"sieve-connect.pl" >"sieve-connect" "1s:/.*:`sh ./find-perl58.sh`:"
chmod +x "sieve-connect"
installing
post-installation fixup
gzipping man pages under /nix/store/9nq7xmrvjapv8mam0zh979qmm25av0av-sieve-connect-0.89/share/man/
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nq7xmrvjapv8mam0zh979qmm25av0av-sieve-connect-0.89/bin
patching script interpreter paths in /nix/store/9nq7xmrvjapv8mam0zh979qmm25av0av-sieve-connect-0.89
/nix/store/9nq7xmrvjapv8mam0zh979qmm25av0av-sieve-connect-0.89
```
