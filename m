From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.dates missing dependence
Date: Thu, 03 Jan 2019 16:21:48 +0000
Message-ID: <53118.c451194629@nixpkgs.nixlore.dev>
In-Reply-To: <53118@nixpkgs.nixlore.dev>
References: <53118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53118#issuecomment-451194629
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this for now with `nix-build -E 'with import <nixpkgs> {}; pkgs.haskell.lib.doJailbreak (pkgs.haskellPackages.dates)'`
