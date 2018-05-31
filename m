From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20180510 -> 20180525
Date: Thu, 31 May 2018 08:02:07 +0000
Message-ID: <41304.c393445648@nixpkgs.nixlore.dev>
In-Reply-To: <41304@nixpkgs.nixlore.dev>
References: <41304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41304#issuecomment-393445648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41304&attempt_id=b46bc04b-3291-44cf-9c9c-03728406eaee)

Attempted: byacc

Partial log (click to expand)
```
/nix/store/7ks9bl96a1793lxjk9vyxyf80a5m6a5f-coreutils-8.29/bin/install -c yacc /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525/bin/`echo yacc        | sed 's/$//'       |sed 's,x,x,'|sed 's/$//'`
/nix/store/7ks9bl96a1793lxjk9vyxyf80a5m6a5f-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525
shrinking /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525/bin/yacc
gzipping man pages under /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525/bin
patching script interpreter paths in /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525
checking for references to /build in /nix/store/bz6434x282zsy6xz19nbd3fhzmdr4yzy-byacc-20180525...
```
