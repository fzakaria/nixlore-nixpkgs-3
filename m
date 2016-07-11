From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod-5.5.0.0 does not build with unstable
Date: Mon, 11 Jul 2016 22:40:21 +0000
Message-ID: <15922.c231887221@nixpkgs.nixlore.dev>
In-Reply-To: <15922@nixpkgs.nixlore.dev>
References: <15922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15922#issuecomment-231887221
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghc-mod` now compiles and works with `ghc-8.0.1` on recent revisions of unstable NixOS.

``` shell
$ nixos-version 
16.09pre85931.125ffff (Flounder)

$ ghc-mod --version
ghc-mod version 5.5.0.0 compiled by GHC 8.0.1
```
