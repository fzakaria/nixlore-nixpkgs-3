From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: 1.10.2 -> 1.10.3
Date: Fri, 24 Aug 2018 03:53:36 +0000
Message-ID: <45540.c415643375@nixpkgs.nixlore.dev>
In-Reply-To: <45540@nixpkgs.nixlore.dev>
References: <45540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45540#issuecomment-415643375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45540&attempt_id=bdcda1d7-f359-4b28-8b4d-47f57bd74680)

Attempted: riemann_c_client

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3
shrinking /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3/bin/riemann-client
shrinking /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3/lib/libriemann-client.so.0.10.3
gzipping man pages under /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3/lib  /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3/bin
patching script interpreter paths in /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3
checking for references to /build in /nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3...
/nix/store/ci8xkfmp4qk0amd09ri1asfdgw60b0m0-riemann-c-client-1.10.3
```
