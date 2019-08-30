From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.bisc: unmark as broken
Date: Fri, 30 Aug 2019 16:58:14 +0000
Message-ID: <67772.c526674383@nixpkgs.nixlore.dev>
In-Reply-To: <67772@nixpkgs.nixlore.dev>
References: <67772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67772#issuecomment-526674383
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought the broken attribute is determined at the generation of hackage-packages.nix and that it was ok to remove until the next one. Sorry.

> If you are certain that the package actually compiles

Yes, it does: it broke on a recent update but then I fixed it.
