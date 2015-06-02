From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Tue, 02 Jun 2015 13:28:02 +0000
Message-ID: <8129.c107952928@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-107952928
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Should I uninstall the packages that caused that problem first and remove the `doHaddock = false;` from the expressions in pkgs/development/haskell-modules/hackage-packages.nix?
