From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-2.*: Clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 21:15:42 +0000
Message-ID: <37651.c375460042@nixpkgs.nixlore.dev>
In-Reply-To: <37651@nixpkgs.nixlore.dev>
References: <37651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37651#issuecomment-375460042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37651&attempt_id=33bdcfb9-d244-40ba-833f-a40137fd9a01)

Attempted: guile_2_2, guile_2_0

Partial log (click to expand)
```
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9jz54n8p2mxpqcssf2hszxnl0rgcxj1j-guile-2.0.13-dev/lib
patching script interpreter paths in /nix/store/9jz54n8p2mxpqcssf2hszxnl0rgcxj1j-guile-2.0.13-dev
checking for references to /build in /nix/store/9jz54n8p2mxpqcssf2hszxnl0rgcxj1j-guile-2.0.13-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/3h2h76ikqx705fpmpglvm0447jwjia2h-guile-2.0.13-info
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3h2h76ikqx705fpmpglvm0447jwjia2h-guile-2.0.13-info
checking for references to /build in /nix/store/3h2h76ikqx705fpmpglvm0447jwjia2h-guile-2.0.13-info...
/nix/store/13ishxp28fl4yrggsrdfyn8bwwyc2hl6-guile-2.2.3
/nix/store/8y6fnxdl7g444sg63s0yy7g02jm15kgw-guile-2.0.13
```
