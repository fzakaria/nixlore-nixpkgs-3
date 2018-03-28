From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.10.0 -> 3.11.0
Date: Wed, 28 Mar 2018 15:02:45 +0000
Message-ID: <38003.c376919318@nixpkgs.nixlore.dev>
In-Reply-To: <38003@nixpkgs.nixlore.dev>
References: <38003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38003#issuecomment-376919318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38003&attempt_id=51772cf3-1015-4aa8-ad7a-937032556116)

Attempted: facter

Partial log (click to expand)
```
-- Installing: /nix/store/xbm6k97zz3rzdpcf1j04sr4h7xy4cryx-cpp-hocon-0.1.6/include/hocon/config_exception.hpp
-- Installing: /nix/store/xbm6k97zz3rzdpcf1j04sr4h7xy4cryx-cpp-hocon-0.1.6/include/hocon/config.hpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xbm6k97zz3rzdpcf1j04sr4h7xy4cryx-cpp-hocon-0.1.6
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xbm6k97zz3rzdpcf1j04sr4h7xy4cryx-cpp-hocon-0.1.6/lib
patching script interpreter paths in /nix/store/xbm6k97zz3rzdpcf1j04sr4h7xy4cryx-cpp-hocon-0.1.6
checking for references to /build in /nix/store/xbm6k97zz3rzdpcf1j04sr4h7xy4cryx-cpp-hocon-0.1.6...
cannot build derivation '/nix/store/2vaw2v30d8argi81fwh5zav5yjxzb681-facter-3.11.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2vaw2v30d8argi81fwh5zav5yjxzb681-facter-3.11.0.drv' failed
```
