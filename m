From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquid haskell can't find module
Date: Fri, 22 May 2015 16:07:57 +0000
Message-ID: <7945.c104700040@nixpkgs.nixlore.dev>
In-Reply-To: <7945@nixpkgs.nixlore.dev>
References: <7945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7945#issuecomment-104700040
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround, try setting

```
NIX_GHC_LIBDIR=$HOME/.nix-profile/lib/ghc-7.8.4
```

in your environment.
