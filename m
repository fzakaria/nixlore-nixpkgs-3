From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 21:53:07 +0000
Message-ID: <43825.c406425908@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406425908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43825&attempt_id=22a61806-1465-4c45-86e0-27d743a54fe2)

Attempted: haskellPackages.aeson

Partial log (click to expand)
```
cannot build derivation '/nix/store/y1wkhgkgnssk5864fv7vvjwry6c29alc-tasty-quickcheck-0.10.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9fs67lhn1735an8w74x6b5y55m4gx70b-base-orphans-0.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6zz43lqpng19qj1439izzd8sp30psabd-generic-deriving-1.12.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cxkyag0sgv0qbbg2nkwpy2nl9nn8fb6w-uuid-types-1.0.3.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/613g1y5wrl6341f46x0imljhvs4lsf7l-tasty-ant-xml-1.1.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/s7mmzgk24dpyb2ll7rbfpfqfvw8lhcza-scientific-0.3.6.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/by703w7aqvx90n5g06cakcwj8qacj821-attoparsec-0.13.2.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9hvjpzyi25i4zpizx0rfzrz528qliaia-quickcheck-instances-0.3.18.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/q3m6rdqjjbbsxzsxb7vi9vqdk8k9a52z-aeson-1.3.1.1.drv': 25 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q3m6rdqjjbbsxzsxb7vi9vqdk8k9a52z-aeson-1.3.1.1.drv' failed
```
