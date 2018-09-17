From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Mon, 17 Sep 2018 18:42:22 +0000
Message-ID: <46773.c422125789@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-422125789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46773&attempt_id=4c2a7e6b-1796-4ee3-b1a2-44bc12006a13)

Attempted: pkgs.pkgsCross.mingwW64.brotli

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ddc8fkjnsgisyam7yz5zqswzxbpfcpyg-brotli-1.0.5-x86_64-pc-mingw32
shrinking RPATHs of ELF executables and libraries in /nix/store/kyai2bvc0g323dfajh3xr42yil6rdprl-brotli-1.0.5-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/83sfv5l525j0jygfri303pcdzl98r844-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/kyai2bvc0g323dfajh3xr42yil6rdprl-brotli-1.0.5-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/kyai2bvc0g323dfajh3xr42yil6rdprl-brotli-1.0.5-x86_64-pc-mingw32-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/p4bpyk1fwicyq5lwzkza75wvnmb6255g-brotli-1.0.5-x86_64-pc-mingw32-lib
x86_64-pc-mingw32-strip is /nix/store/83sfv5l525j0jygfri303pcdzl98r844-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/p4bpyk1fwicyq5lwzkza75wvnmb6255g-brotli-1.0.5-x86_64-pc-mingw32-lib/lib
patching script interpreter paths in /nix/store/p4bpyk1fwicyq5lwzkza75wvnmb6255g-brotli-1.0.5-x86_64-pc-mingw32-lib
/nix/store/ddc8fkjnsgisyam7yz5zqswzxbpfcpyg-brotli-1.0.5-x86_64-pc-mingw32
```
