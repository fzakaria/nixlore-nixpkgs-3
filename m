From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem Installing GHC on Raspberry Pi 3
Date: Tue, 28 Nov 2017 17:10:54 +0000
Message-ID: <31666.c347594094@nixpkgs.nixlore.dev>
In-Reply-To: <31666@nixpkgs.nixlore.dev>
References: <31666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31666#issuecomment-347594094
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess, Thanks! I'm building it now.

*edit*: Same problem here. 
```
virtual memory exhausted: Cannot allocate memory
`cc' failed in phase `C Compiler'. (Exit code: 1)
ghc/ghc.mk:111: ghc/stage1/package-data.mk: No such file or directory
make[1]: *** [utils/ghc-cabal/ghc.mk:48: utils/ghc-cabal/dist/build/tmp/ghc-cabal] Error 1
make: *** [Makefile:130: all] Error 2
```

Trying with 3 gb of swap!
