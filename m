From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript test fails
Date: Thu, 23 Jul 2015 20:35:21 +0000
Message-ID: <8965.c124232863@nixpkgs.nixlore.dev>
In-Reply-To: <8965@nixpkgs.nixlore.dev>
References: <8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8965#issuecomment-124232863
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what you mean.

This is what I use:
https://github.com/NixOS/nixpkgs/blob/ea3382bb69e542b7af7cdc1407abd9e0dc757c68/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix#L64

I'm using nixos pre release ((nixos-15.06) and the following config:

```
...
environment.systemPackages = with pkgs; [
  haskellPackages.purescript
]
```
