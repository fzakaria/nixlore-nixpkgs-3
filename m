From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of haskell projects
Date: Thu, 10 Jul 2014 22:32:41 +0000
Message-ID: <3220.c48673404@nixpkgs.nixlore.dev>
In-Reply-To: <3220@nixpkgs.nixlore.dev>
References: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220#issuecomment-48673404
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Starting with 7.8, GHC now accepts a -j flag to allow using multiple CPU
cores to build a single package. This build performance enhancement
is now exposed as a -j flag on cabal build (and also cabal test/bench/run).
Build time improvements are modest, but free.
```

Source: http://blog.johantibell.com/2014/04/announcing-cabal-120.html
