From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Wed, 07 Nov 2018 08:15:53 +0000
Message-ID: <49573.c436540407@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-436540407
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=cc954ecd-70f3-4f7f-8277-a2579ef0fa31)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
copying path '/nix/store/lmbk9q370nall4pbahrm0hnaikpg8r3f-texlive-bin-2018-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/crvv8sq56a2qqlrd5gqsxrx4x74rmnmm-texlive-core-big.bin-2018-luatex' from 'https://cache.nixos.org'...
copying path '/nix/store/l46xml3a26k3gv6wj9f8aiwvmsbzfaxw-texlive-core-big.bin-2018-metafont' from 'https://cache.nixos.org'...
copying path '/nix/store/2m71836aw0k94p0rvf6z7pa1w4zzwswh-texlive-xdvi.bin-2018' from 'https://cache.nixos.org'...
copying path '/nix/store/q478pwvq4cz28f386b9dgkk65bwkcwmn-yoda-1.7.3' from 'https://cache.nixos.org'...
copying path '/nix/store/23aiwc0f9visq83bpi5vshp3sx7rhlr7-texlive-combined-2018' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/0dp7ci525pbdv30glrqa5mg1bq0yjq5g-rivet-2.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1zii6q5410pwidns7kk7qxzd7vsjflhn-thepeg-2.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8jyc44mip42zb1gik1p85bmnm2xvzmr7-herwig-7.1.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/8jyc44mip42zb1gik1p85bmnm2xvzmr7-herwig-7.1.4.drv', '/nix/store/lnj74dig2snxa1cggkxdjwhc82hi7z6g-fastjet-3.3.2.drv' failed
```
