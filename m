From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 8.0.1 is actually ghc 8.0.0 in nixos-16.03
Date: Thu, 30 Jun 2016 19:44:04 +0000
Message-ID: <16629.c229767346@nixpkgs.nixlore.dev>
In-Reply-To: <16629@nixpkgs.nixlore.dev>
References: <16629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16629#issuecomment-229767346
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master:

```
$ $(nix-build -A ghc)/bin/ghc --version
The Glorious Glasgow Haskell Compilation System, version 8.0.1
```
