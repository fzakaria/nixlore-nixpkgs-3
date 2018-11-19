From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: 1.6.2 -> 1.7.0
Date: Mon, 19 Nov 2018 15:19:07 +0000
Message-ID: <50736.c439928486@nixpkgs.nixlore.dev>
In-Reply-To: <50736@nixpkgs.nixlore.dev>
References: <50736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50736#issuecomment-439928486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50736&attempt_id=4fe3075c-12a6-40a0-96a1-8584f57d1e08)

Attempted: hunspell

Partial log (click to expand)
```
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3azq4lk178cma6s4d8w0s7162rqp5s52-hunspell-1.7.0/lib
patching script interpreter paths in /nix/store/3azq4lk178cma6s4d8w0s7162rqp5s52-hunspell-1.7.0
checking for references to /build/ in /nix/store/3azq4lk178cma6s4d8w0s7162rqp5s52-hunspell-1.7.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/s954m061r6jx840dk3f7zbdvnfii9wr5-hunspell-1.7.0-man
gzipping man pages under /nix/store/s954m061r6jx840dk3f7zbdvnfii9wr5-hunspell-1.7.0-man/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s954m061r6jx840dk3f7zbdvnfii9wr5-hunspell-1.7.0-man
checking for references to /build/ in /nix/store/s954m061r6jx840dk3f7zbdvnfii9wr5-hunspell-1.7.0-man...
/nix/store/d98v9m071jxc7qcggdig0yl0015rg5gl-hunspell-1.7.0-bin
```
