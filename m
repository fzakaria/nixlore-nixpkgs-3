From: "sopvop" <sopvop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for haskell ecosystem
Date: Fri, 25 Nov 2016 12:55:26 +0000
Message-ID: <4504.c262952534@nixpkgs.nixlore.dev>
In-Reply-To: <4504@nixpkgs.nixlore.dev>
References: <4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-262952534
X-GitHub-Login: sopvop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with ghc 8.0.2 `./Setup.hs` should support `--libdir` and `--dynlibdir` flags, first one is for static libraries and  second for dynamic. [Docs](http://cabal.readthedocs.io/en/latest/installing-packages.html?#cmdoption-setup-configure--dynlibdir), and commit  - https://github.com/haskell/cabal/pull/4011
