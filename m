From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bitcoin: 0.16.3 -> 0.17.0
Date: Thu, 04 Oct 2018 07:21:43 +0000
Message-ID: <47855.c426911953@nixpkgs.nixlore.dev>
In-Reply-To: <47855@nixpkgs.nixlore.dev>
References: <47855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47855#issuecomment-426911953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47855&attempt_id=43116de8-8bce-4c0f-8d0f-a1fb531df302)

Attempted: bitcoin

Partial log (click to expand)
```
shrinking /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0/bin/bitcoin-cli
shrinking /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0/bin/bitcoind
shrinking /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0/lib/libbitcoinconsensus.so.0.0.0
gzipping man pages under /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0/lib  /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0/bin
patching script interpreter paths in /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0
checking for references to /build in /nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0...
postPatchMkspecs
/nix/store/qd0ag89y0h9i9g234r480bws1f6i63hi-bitcoin-0.17.0
```
