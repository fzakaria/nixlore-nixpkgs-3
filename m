From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell-widgets doesn't build
Date: Mon, 05 Oct 2015 23:36:49 +0000
Message-ID: <10245.c145698647@nixpkgs.nixlore.dev>
In-Reply-To: <10245@nixpkgs.nixlore.dev>
References: <10245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10245#issuecomment-145698647
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting in my ~/.nixpkgs/config.nix

```
ihaskell-widgets = pkgs.haskell.lib.dontHaddock super.ihaskell-widgets
```

builds the package, so it is an haddoc problem. The widgets don't work though, most probably because ipywidgets is missing.
