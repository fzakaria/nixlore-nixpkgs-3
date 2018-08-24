From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.2 -> 1.10.3
Date: Fri, 24 Aug 2018 03:52:49 +0000
Message-ID: <45540.c415643280@nixpkgs.nixlore.dev>
In-Reply-To: <45540@nixpkgs.nixlore.dev>
References: <45540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45540#issuecomment-415643280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45540&attempt_id=0f24f91c-2bd6-4be0-9afd-9feec6a30610)

Attempted: riemann_c_client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3
shrinking /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3/bin/riemann-client
shrinking /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3/lib/libriemann-client.so.0.10.3
gzipping man pages under /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3/lib  /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3/bin
patching script interpreter paths in /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3
checking for references to /build in /nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3...
/nix/store/4z6fs4gpm2da163aj3g156ac9hhav6n2-riemann-c-client-1.10.3
```
