From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.luaevent: 0.4.3 -> 0.4.4
Date: Tue, 20 Mar 2018 23:16:26 +0000
Message-ID: <37498.c374789541@nixpkgs.nixlore.dev>
In-Reply-To: <37498@nixpkgs.nixlore.dev>
References: <37498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37498#issuecomment-374789541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37498&attempt_id=33a45376-19fc-4133-8eee-1a032c1103b0)

Attempted: lua51Packages.luaevent

Partial log (click to expand)
```
mkdir -p /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4/lib/lua/5.1/luaevent/
install core.so /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4/lib/lua/5.1/luaevent/core.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4
shrinking /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4/lib/lua/5.1/luaevent/core.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4/lib
patching script interpreter paths in /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4
checking for references to /build in /nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4...
/nix/store/zrmbrhj2f1wpkxk73xjml5cnnml0kb1g-lua5.1-luaevent-0.4.4
```
