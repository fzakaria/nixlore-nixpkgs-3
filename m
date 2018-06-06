From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdns: 1.4.1 -> 1.4.2
Date: Wed, 06 Jun 2018 20:04:22 +0000
Message-ID: <41595.c395195919@nixpkgs.nixlore.dev>
In-Reply-To: <41595@nixpkgs.nixlore.dev>
References: <41595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41595#issuecomment-395195919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41595&attempt_id=f1ba73a9-9aa7-48f6-ab03-2648d30f26ac)

Attempted: getdns, stubby

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3
shrinking /nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3/bin/stubby
gzipping man pages under /nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3/bin
patching script interpreter paths in /nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3
checking for references to /build in /nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3...
/nix/store/6b6bc49a66v0zc6qyvh53176i8k1v2a4-getdns-1.4.2
/nix/store/p886bnj0xk86qpyg7ngll8yrgh8xnqvm-stubby-0.2.3
```
