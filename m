From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.11.3 -> 3.11.4
Date: Sat, 01 Sep 2018 10:29:23 +0000
Message-ID: <45836.c417849122@nixpkgs.nixlore.dev>
In-Reply-To: <45836@nixpkgs.nixlore.dev>
References: <45836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45836#issuecomment-417849122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45836&attempt_id=70a2c2a8-1761-41b0-bdf3-2b391f2eea49)

Attempted: facter

Partial log (click to expand)
```
-- Installing: /nix/store/wb0fpx53wlpf61q1im5cxhj0h7ldy9yl-cpp-hocon-0.1.7/include/hocon/config_exception.hpp
-- Installing: /nix/store/wb0fpx53wlpf61q1im5cxhj0h7ldy9yl-cpp-hocon-0.1.7/include/hocon/config.hpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wb0fpx53wlpf61q1im5cxhj0h7ldy9yl-cpp-hocon-0.1.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wb0fpx53wlpf61q1im5cxhj0h7ldy9yl-cpp-hocon-0.1.7/lib
patching script interpreter paths in /nix/store/wb0fpx53wlpf61q1im5cxhj0h7ldy9yl-cpp-hocon-0.1.7
checking for references to /build in /nix/store/wb0fpx53wlpf61q1im5cxhj0h7ldy9yl-cpp-hocon-0.1.7...
cannot build derivation '/nix/store/chy419zqwqx1vaqvwc9mn06j0iph6jw7-facter-3.11.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/chy419zqwqx1vaqvwc9mn06j0iph6jw7-facter-3.11.4.drv' failed
```
