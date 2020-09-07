From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Mon, 07 Sep 2020 00:27:40 +0000
Message-ID: <32435.c687946581@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-687946581
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice to be able to get `wineWowPackages.full.override { wineRelease = "staging"; }` pre-built somehow. `wineWowPackages.staging` (built by hydra) is based on `wineWowPackages.base`, which is missing stuff.

Maybe `nixpkgs.wine-staging` should be updated to be based on wineWow? Or `staging` in `wine-packages.nix` could be based on `full`?
