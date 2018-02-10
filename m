From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix darwin build
Date: Sat, 10 Feb 2018 13:23:23 +0000
Message-ID: <33512.c364653206@nixpkgs.nixlore.dev>
In-Reply-To: <33512@nixpkgs.nixlore.dev>
References: <33512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33512#issuecomment-364653206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33512&attempt_id=37781425-f7cc-4ab7-8c29-f016cf379f81)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash PREFIX=\$\(out\) LUA_INCLUDE=/nix/store/pdl3va70sl21qf7m1kb5lcgja9cj8b77-lua-5.2.3/include LUA_LIB=/nix/store/pdl3va70sl21qf7m1kb5lcgja9cj8b77-lua-5.2.3/lib/liblua.so
[1/3] install -m 644 bin/wordgrinder.1 /nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1/share/man/man1/wordgrinder.1
[2/3] install -m 644 README.wg /nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1/share/doc/wordgrinder/README.wg
[3/3] install -m 755 bin/wordgrinder-builtin-curses-release-stripped /nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1/bin/wordgrinder
post-installation fixup
gzipping man pages under /nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1/bin
patching script interpreter paths in /nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1
/nix/store/apfxviv8jl06qjbrp989bxa0y3v4if9s-wordgrinder-0.7.1
```
