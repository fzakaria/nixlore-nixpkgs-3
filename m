From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 12:57:13 +0000
Message-ID: <34023.c358959407@nixpkgs.nixlore.dev>
In-Reply-To: <34023@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#issuecomment-358959407
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, done -- the PR now has only the minimum required to provide the following experience:
```
deepfire@andromedae:~/nixpkgs$ nix-shell -p haskell.compiler.ghc841

[nix-shell:~/nixpkgs]$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 8.4.20180115
```

I hope to work with you to submit the rest in a subsequent PR.
