From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak cachix build
Date: Mon, 02 Sep 2019 13:00:21 +0000
Message-ID: <67914.c527139756@nixpkgs.nixlore.dev>
In-Reply-To: <67914@nixpkgs.nixlore.dev>
References: <67914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67914#issuecomment-527139756
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I believe the nixpkgs haskell maintainers generally don't want PRs to touch the `pkgs/development/haskell-modules/hackage-packages.nix` file.  Could you remove your changes from this file?

(https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525522019)
