From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.1 -> 1.10.2
Date: Wed, 04 Jul 2018 01:03:18 +0000
Message-ID: <42961.c402332763@nixpkgs.nixlore.dev>
In-Reply-To: <42961@nixpkgs.nixlore.dev>
References: <42961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42961#issuecomment-402332763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42961&attempt_id=fca4bb93-1f12-4704-a157-8b15877cedcb)

Attempted: riemann_c_client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2
shrinking /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2/bin/riemann-client
shrinking /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2/lib/libriemann-client.so.0.10.2
gzipping man pages under /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2/lib  /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2/bin
patching script interpreter paths in /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2
checking for references to /build in /nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2...
/nix/store/f7rlfng5jcb64yvyrfa0gqlw86pr45x9-riemann-c-client-1.10.2
```
