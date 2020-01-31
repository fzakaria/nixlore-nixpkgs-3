From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell generic-builder: Fix package conf handling
Date: Fri, 31 Jan 2020 15:25:43 +0000
Message-ID: <78738.c580778217@nixpkgs.nixlore.dev>
In-Reply-To: <78738@nixpkgs.nixlore.dev>
References: <78738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78738#issuecomment-580778217
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be failing, but that very much seems unrelated:
```
make[1]: *** [compiler/ghc.mk:445: compiler/stage2/build/HsInstances.p_o] Segmentation fault (core dumped)
```

I hope that's just a transient failure, I'll restart the build
