From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haste-compiler: fix so that it now builds and runs
Date: Mon, 11 Apr 2016 15:32:30 +0000
Message-ID: <14581.c208403431@nixpkgs.nixlore.dev>
In-Reply-To: <14581@nixpkgs.nixlore.dev>
References: <14581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14581#issuecomment-208403431
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change causes an evaluation error:

```
in job ‘haskell.packages.lts.haste-compiler’:
```

anonymous function at [1m/nix/store/x9x3jcyma959rx4a55sfiw852r70chlb-git-export/pkgs/development/tools/haskell/haste/haste-compiler.nix[0m:1:1 called with unexpected argument ‘mkDerivation’, at [1m/nix/store/x9x3jcyma959rx4a55sfiw852r70chlb-git-export/lib/customisation.nix[0m:56:12
