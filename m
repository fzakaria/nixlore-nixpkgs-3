From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 20 Jul 2020 17:52:34 +0000
Message-ID: <66277.c661240789@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-661240789
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird:

```
$ du -sh $(nix-build -A ghc.all)
772M	/nix/store/3gjadbpgnvfm7bri919zxvhrsrqar729-ghc-8.8.3
69M	/nix/store/n7gxgd8fisrvkivlpmg7sxlaaq82vv2x-ghc-8.8.3-doc
```

https://hydra.nixos.org/build/123859214
