From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 09:35:21 +0000
Message-ID: <43332.c404107584@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404107584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=2d2ca164-96d4-4d4a-9472-767f375e1221)

Attempted: libndctl

Partial log (click to expand)
```
gzipping man pages under /nix/store/zrd0lypdj31l31xkhbh2z4hh0ck52g3p-libndctl-61.2-man/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zrd0lypdj31l31xkhbh2z4hh0ck52g3p-libndctl-61.2-man
checking for references to /build in /nix/store/zrd0lypdj31l31xkhbh2z4hh0ck52g3p-libndctl-61.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/p638ddiqyribb1fz36bn4pnjjxsy3jbr-libndctl-61.2-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p638ddiqyribb1fz36bn4pnjjxsy3jbr-libndctl-61.2-dev/lib
patching script interpreter paths in /nix/store/p638ddiqyribb1fz36bn4pnjjxsy3jbr-libndctl-61.2-dev
checking for references to /build in /nix/store/p638ddiqyribb1fz36bn4pnjjxsy3jbr-libndctl-61.2-dev...
/nix/store/c0kgja9bg18qqi7hi6af54z33fm3w2b4-libndctl-61.2
```
