From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: unbreak cachix, hnix, hnix-store-remote
Date: Sat, 07 Sep 2019 16:46:56 +0000
Message-ID: <68272.c529124940@nixpkgs.nixlore.dev>
In-Reply-To: <68272@nixpkgs.nixlore.dev>
References: <68272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68272#issuecomment-529124940
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still a broken = true; for cachix in hackage-packages.nix
