From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xcbproto: 1.12 -> 1.13
Date: Wed, 21 Mar 2018 12:33:42 +0000
Message-ID: <37557.c374921431@nixpkgs.nixlore.dev>
In-Reply-To: <37557@nixpkgs.nixlore.dev>
References: <37557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37557#issuecomment-374921431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37557&attempt_id=c07ac2f2-34f6-4fae-8ba9-3b0142885edc)

Attempted: xorg.xcbproto

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-xcb-proto-1.13.drv-0/xcb-proto-1.13'
make[1]: Leaving directory '/tmp/nix-build-xcb-proto-1.13.drv-0/xcb-proto-1.13'
propagating requisites 
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9vps2vdxhi67d3b9l9r9pnzmxipkr0vy-xcb-proto-1.13
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vps2vdxhi67d3b9l9r9pnzmxipkr0vy-xcb-proto-1.13/lib
patching script interpreter paths in /nix/store/9vps2vdxhi67d3b9l9r9pnzmxipkr0vy-xcb-proto-1.13
checking for references to /tmp/nix-build-xcb-proto-1.13.drv-0 in /nix/store/9vps2vdxhi67d3b9l9r9pnzmxipkr0vy-xcb-proto-1.13...
/nix/store/9vps2vdxhi67d3b9l9r9pnzmxipkr0vy-xcb-proto-1.13
```
