From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: implement enableParallelChecking option
Date: Wed, 05 Sep 2018 03:56:13 +0000
Message-ID: <46079.c418591610@nixpkgs.nixlore.dev>
In-Reply-To: <46079@nixpkgs.nixlore.dev>
References: <46079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46079#issuecomment-418591610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46079&attempt_id=b4d67adb-53e4-4107-9f52-b0271796b400)

Attempted: gettext, stdenv, tor

Partial log (click to expand)
```
checking for references to /build in /nix/store/hljn7srinmriwz1jlgidw6c8ay9sak83-util-linux-2.32.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/lijzpjivqbqqsw0bpbyl9kx2kalvmrc6-util-linux-2.32.1-man
gzipping man pages under /nix/store/lijzpjivqbqqsw0bpbyl9kx2kalvmrc6-util-linux-2.32.1-man/share/man/
strip is /nix/store/b27fx9fb7dngr563b0dy9krhgk2ap01w-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lijzpjivqbqqsw0bpbyl9kx2kalvmrc6-util-linux-2.32.1-man
checking for references to /build in /nix/store/lijzpjivqbqqsw0bpbyl9kx2kalvmrc6-util-linux-2.32.1-man...
cannot build derivation '/nix/store/nglpryb2sdfv7b0jma57504z4h351ywn-glib-2.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1igiijfg9lymhcwribfn31iwbls6mf9y-systemd-239.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/vdni40p2ra3xj7i06wiv6nn7mva73slg-tor-0.3.3.9.drv': 4 dependencies couldn't be built
error: build of '/nix/store/vdni40p2ra3xj7i06wiv6nn7mva73slg-tor-0.3.3.9.drv' failed
```
