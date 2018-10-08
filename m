From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 19:10:38 +0000
Message-ID: <48066.c427947379@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-427947379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48066&attempt_id=3136dac9-1726-4612-92c3-99ccaf99e775)

Attempted: arrow-cpp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0
shrinking /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0/lib/libarrow.so.11.0.0
shrinking /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0/lib/libarrow_python.so.11.0.0
shrinking /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0/lib/libparquet.so.11.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0/lib
patching script interpreter paths in /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0
checking for references to /build in /nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0...
/nix/store/p59817193q0shn9mkmwrnayxwx79dchh-arrow-cpp-0.11.0
```
