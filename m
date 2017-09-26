From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip fails on darwin with "mv: Argument list too long"
Date: Tue, 26 Sep 2017 22:40:51 +0000
Message-ID: <27448.c332356984@nixpkgs.nixlore.dev>
In-Reply-To: <27448@nixpkgs.nixlore.dev>
References: <27448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27448#issuecomment-332356984
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did not seem to fix it for me.  I get a different error now.  Is there something else I have to do?

I am using [nixpkgs via this](https://github.com/reflex-frp/reflex-platform/blob/8c87f33461c9c5c11f50b79f322f8d649ca04836/nixpkgs/github.json), but I also tried [this](https://github.com/reflex-frp/reflex-platform/blob/93f5e9cbb471868769d176506ef2e877f3239027/nixpkgs/github.json).

```
unpacking source archive /private/var/folders/fg/y5gns8p14ggc90xrdwy30d2h0000gn/T/nix-build-all-cabal-hashes-adb039bba3bb46941c3ee08bdd68f25bf2aa5c60-src.drv-0/adb039bba3bb46941c3ee08bdd68f25bf2aa5c60.tar.gz
output path ‘/nix/store/c0qm53x7lp1y76a90ffj8wb5h114wvsh-all-cabal-hashes-adb039bba3bb46941c3ee08bdd68f25bf2aa5c60-src’ has r:sha256 hash ‘10ydg8cszxyaqml4kias205xnxrq2zx3ja2md1ni3fnwbff6c67q’ when ‘0mjkrbifag39gm153v5wn555jq7ckwn8s3f1wwsdw67wmql4gcn7’ was expected
cannot build derivation ‘/nix/store/jmryxnaxsl2ys5pbq8q3xk2i8szfc7h0-cabal2nix-constraints-0.9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jmryxnaxsl2ys5pbq8q3xk2i8szfc7h0-cabal2nix-constraints-0.9.drv’ failed
```
