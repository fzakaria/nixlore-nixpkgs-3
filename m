From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Sat, 16 Mar 2019 17:35:35 +0000
Message-ID: <36200.c473568328@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-473568328
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So which of the patches https://github.com/input-output-hk/iohk-nix/tree/master/patches/ghc do we need to get into `nixpkgs` to get
```
nix-build -A pkgs.pkgsCross.mingwW64.haskellPackages.hello
```
to compile?
