From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.importify broken
Date: Thu, 22 Nov 2018 13:44:35 +0000
Message-ID: <41751.c441035107@nixpkgs.nixlore.dev>
In-Reply-To: <41751@nixpkgs.nixlore.dev>
References: <41751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41751#issuecomment-441035107
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that currently, this is broken (at least for me) in a dependency: `log-warper`:
```
Setup: Encountered missing dependencies:
aeson ==1.2.*,
fmt >=0.5.0.0 && <0.6,
lifted-async ==0.9.*,
o-clock >=0.1.1 && <0.2,
universum >=1.1.0 && <1.2

builder for '/nix/store/ljk9dmvh337dgkxkx3rp0nfwqd98cxm1-log-warper-1.8.11.drv' failed with exit code 1
```
