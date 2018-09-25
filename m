From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin: don't build things not used, enable parallel building
Date: Tue, 25 Sep 2018 06:57:28 +0000
Message-ID: <47258.c424228668@nixpkgs.nixlore.dev>
In-Reply-To: <47258@nixpkgs.nixlore.dev>
References: <47258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47258#issuecomment-424228668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47258&attempt_id=31b3c8c7-6a1e-4df7-886b-e0f9d42b1813)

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
