From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] src: 1.17 -> 1.18
Date: Mon, 19 Mar 2018 02:04:47 +0000
Message-ID: <37355.c374080517@nixpkgs.nixlore.dev>
In-Reply-To: <37355@nixpkgs.nixlore.dev>
References: <37355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37355#issuecomment-374080517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37355&attempt_id=c553ba99-369d-4915-aee8-53a9a967fc4f)

Attempted: src

Partial log (click to expand)
```
install src "/nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18/bin"
install -m644 src.1 "/nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18/share/man/man1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18
gzipping man pages under /nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18/bin
patching script interpreter paths in /nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18
checking for references to /build in /nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18...
/nix/store/j464wl4fhm6l11wgq3iis28rfhcdp1ww-src-1.18
```
