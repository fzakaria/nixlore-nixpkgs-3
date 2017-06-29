From: "rcherrueau" <rcherrueau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: use older version of apply-refact with ghc-8.0.x
Date: Thu, 29 Jun 2017 16:31:36 +0000
Message-ID: <26896.c312021262@nixpkgs.nixlore.dev>
In-Reply-To: <26896@nixpkgs.nixlore.dev>
References: <26896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26896#issuecomment-312021262
X-GitHub-Login: rcherrueau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I believe that we should support one compiler version at the time -- which is currently GHC 8.0.2 -- and that all packages in haskellPackages (which uses that compiler) should build.

OK, I will do so for GHC 8.0.2. Just two questions:
- Where is the soft that takes the `configuration-hackage2nix.yaml` and produces the `hackage-packages.nix`? I just want to be sure that I am applying the correct modification to `configuration-hackage2nix.yaml`.
- Do you know when `haskellPackages` will use GHC 8.2.x?
