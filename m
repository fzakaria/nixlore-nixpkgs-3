From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin: don't build things not used, enable parallel building
Date: Mon, 24 Sep 2018 03:35:08 +0000
Message-ID: <47258.c423870867@nixpkgs.nixlore.dev>
In-Reply-To: <47258@nixpkgs.nixlore.dev>
References: <47258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47258#issuecomment-423870867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47258&attempt_id=e1848699-bb1c-4722-8dc9-8220c910da7d)

Attempted: bitcoin

Partial log (click to expand)
```
shrinking /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3/bin/bitcoin-cli
shrinking /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3/bin/bitcoind
shrinking /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3/lib  /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3/bin
patching script interpreter paths in /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3
checking for references to /build in /nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3...
postPatchMkspecs
/nix/store/z992xm0942x6vkq87592bb12wzkm7l93-bitcoin-0.16.3
```
