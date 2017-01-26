From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: fix amazonka package suite dependencies
Date: Thu, 26 Jan 2017 23:33:30 +0000
Message-ID: <22143.c275547638@nixpkgs.nixlore.dev>
In-Reply-To: <22143@nixpkgs.nixlore.dev>
References: <22143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22143#issuecomment-275547638
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml maybe?

I ran

```
$ git grep amazonka | grep 1.4.3
```

and that's the only file that showed up. Nothing in cabal2nix either.
