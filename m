From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtirpc: 1.0.3 -> 1.1.4
Date: Fri, 31 Aug 2018 18:41:15 +0000
Message-ID: <45815.c417755697@nixpkgs.nixlore.dev>
In-Reply-To: <45815@nixpkgs.nixlore.dev>
References: <45815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45815#issuecomment-417755697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45815&attempt_id=cc786792-627a-4116-859e-2e924163d039)

Attempted: rpcbind, nfs-utils, libnsl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1dvxhyaj5plnxdzqnmyad5qpm1vkf752-nfs-utils-2.3.2-lib
checking for references to /build in /nix/store/1dvxhyaj5plnxdzqnmyad5qpm1vkf752-nfs-utils-2.3.2-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/p1f8cfp0s91d322m8ixnmjabp2xisj79-nfs-utils-2.3.2-man
gzipping man pages under /nix/store/p1f8cfp0s91d322m8ixnmjabp2xisj79-nfs-utils-2.3.2-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p1f8cfp0s91d322m8ixnmjabp2xisj79-nfs-utils-2.3.2-man
checking for references to /build in /nix/store/p1f8cfp0s91d322m8ixnmjabp2xisj79-nfs-utils-2.3.2-man...
/nix/store/a6na02y4sjk4q6b081h0bazw0i04ia0z-rpcbind-1.2.5
/nix/store/lkqb7hn816g6y5hp62rmc9krryhdaa3x-nfs-utils-2.3.2
/nix/store/zls7hy93l7nrw8v1ggzj4l5mblpnp68c-libnsl-1.1.0
```
