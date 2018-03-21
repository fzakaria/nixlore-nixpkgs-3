From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.luarocks: 2.4.3 -> 2.4.4
Date: Wed, 21 Mar 2018 00:16:47 +0000
Message-ID: <37505.c374800736@nixpkgs.nixlore.dev>
In-Reply-To: <37505@nixpkgs.nixlore.dev>
References: <37505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37505#issuecomment-374800736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37505&attempt_id=b050a3e1-cf13-4925-a170-bbdf908baf26)

Attempted: lua51Packages.luarocks

Partial log (click to expand)
```
   echo '   { name = [[system]], root = [[/nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4]] }' >> "/nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
   echo '}' >> "/nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4/etc/luarocks/config-5.1.lua" ;\
fi
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4/bin
patching script interpreter paths in /nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4
checking for references to /build in /nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4...
/nix/store/8b00fvrbykdn4w8jkj195mw3sdjbm269-luarocks-2.4.4
```
