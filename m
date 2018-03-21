From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.lpeg: 0.12 -> 1.0.1
Date: Wed, 21 Mar 2018 01:26:10 +0000
Message-ID: <37501.c374810770@nixpkgs.nixlore.dev>
In-Reply-To: <37501@nixpkgs.nixlore.dev>
References: <37501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37501#issuecomment-374810770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37501&attempt_id=247a2fed-d323-4db5-b60b-e2b52ca009c3)

Attempted: lua52Packages.lpeg

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lpeg-1.0.1'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fsk2jl678p62lafynavdwx0mwp6bsv2a-lua5.2-lpeg-1.0.1
shrinking /nix/store/fsk2jl678p62lafynavdwx0mwp6bsv2a-lua5.2-lpeg-1.0.1/lib/lua/5.2/lpeg.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsk2jl678p62lafynavdwx0mwp6bsv2a-lua5.2-lpeg-1.0.1/lib
patching script interpreter paths in /nix/store/fsk2jl678p62lafynavdwx0mwp6bsv2a-lua5.2-lpeg-1.0.1
checking for references to /build in /nix/store/fsk2jl678p62lafynavdwx0mwp6bsv2a-lua5.2-lpeg-1.0.1...
/nix/store/fsk2jl678p62lafynavdwx0mwp6bsv2a-lua5.2-lpeg-1.0.1
```
