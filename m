From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Fri, 06 Sep 2019 17:51:48 +0000
Message-ID: <66277.c528951331@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-528951331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiment 1: default ghc with llvm 7
```
1.9G    /nix/store/9rrxz1gvrw8sjmgl519rrxz4lrq8i8gv-ghc-8.6.5
```
It complains, but it succeeds and the resulting ghci starts for me.
```
You are using an unsupported version of LLVM!
Currently only 6.0 is supported.
We will try though...
```

That seems usable.  Any thoughts?
