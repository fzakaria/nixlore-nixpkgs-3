From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Haskell updates
Date: Wed, 02 Oct 2019 13:37:14 +0000
Message-ID: <69886.c537495450@nixpkgs.nixlore.dev>
In-Reply-To: <69886@nixpkgs.nixlore.dev>
References: <69886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69886#issuecomment-537495450
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A haskellPackages.haddock
/nix/store/whfsdjijy0arma080lw8s087gl11pbsy-haddock-2.22.0
```

It seems to work again. Going to merge after CI passes the evaluation checks.
