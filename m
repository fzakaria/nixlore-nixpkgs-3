From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll-images: unmark as broken
Date: Tue, 09 Jul 2019 07:56:01 +0000
Message-ID: <63530.r259326438@nixpkgs.nixlore.dev>
In-Reply-To: <63530@nixpkgs.nixlore.dev>
References: <63530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63530#pullrequestreview-259326438
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You have to remove the build from the list of broken packages in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.
