From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex cannot build with the latest haskellNG + 7.10
Date: Thu, 23 Apr 2015 19:51:43 +0000
Message-ID: <7527.c95698277@nixpkgs.nixlore.dev>
In-Reply-To: <7527@nixpkgs.nixlore.dev>
References: <7527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7527#issuecomment-95698277
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Sounds good.  Just FYI, here are the other Haskell packages I wasn't able to build with the latest, for various reasons:

```
haskell-CC-delcont-0.2
haskell-doctest-prop-0.2
haskell-recursion-schemes-4.1
haskell-liquidhaskell-0.3.1.0
haskell-compdata-0.9
haskell-machines-0.4.1
haskell-ghc-mod-5.2.1.2
haskell-arithmoi-0.4.1.2
splot-0.3.12
haskell-timeparsers-0.3.2
timeplot-1.0.28
haskell-time-recurrence-0.9.2
haskell-zip-archive-0.2.3.7
haskell-idris-0.9.17.1
haskell-singletons-1.1.1
haskell-thyme-0.3.5.5
```

I'll start narrowing the issues and reporting them upstream.
