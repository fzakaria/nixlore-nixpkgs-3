From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove bin/test
Date: Thu, 08 Sep 2016 17:36:30 +0000
Message-ID: <18403.c245676863@nixpkgs.nixlore.dev>
In-Reply-To: <18403@nixpkgs.nixlore.dev>
References: <18403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18403#issuecomment-245676863
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't modify the `hackage-packages.nix` file because that's generated, but there's a bunch of other configuration for overrides. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix
