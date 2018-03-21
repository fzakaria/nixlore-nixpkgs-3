From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.luaevent: 0.4.3 -> 0.4.4
Date: Wed, 21 Mar 2018 01:25:46 +0000
Message-ID: <37498.c374810720@nixpkgs.nixlore.dev>
In-Reply-To: <37498@nixpkgs.nixlore.dev>
References: <37498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37498#issuecomment-374810720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37498&attempt_id=ad40cdc0-de0b-4797-af33-d35591d3f252)

Attempted: lua51Packages.luaevent

Partial log (click to expand)
```
mkdir -p /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4/lib/lua/5.1/luaevent/
install core.so /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4/lib/lua/5.1/luaevent/core.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4
shrinking /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4/lib/lua/5.1/luaevent/core.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4/lib
patching script interpreter paths in /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4
checking for references to /build in /nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4...
/nix/store/p0130dpjhicsqkx4dxhi707893lgq8bi-lua5.1-luaevent-0.4.4
```
