From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.binary-strict: marked as broken although it builds just fine
Date: Tue, 21 Apr 2020 22:26:46 +0000
Message-ID: <85722.c617445812@nixpkgs.nixlore.dev>
In-Reply-To: <85722@nixpkgs.nixlore.dev>
References: <85722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85722#issuecomment-617445812
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also new to the Nix way of packaging Haskell, but I believe that there is an entry for binary-strict in /pkgs/development/haskell-modules/configuration-hackage2nix.yaml (line 3113) in the section `broken-packages`.
