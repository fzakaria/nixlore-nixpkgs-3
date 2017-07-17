From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Mon, 17 Jul 2017 17:15:09 +0000
Message-ID: <27196.c315819488@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-315819488
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I extended `cabal2nix` to generate a `hasDataDir` attribute for all expressions in https://github.com/NixOS/cabal2nix/commit/e7801191983fe37a45cc2371fcf5d493a3e82c38. An updated package set is in 1c79c4dc98e8a9231cbbf40fcaeecab67cfe5cf1.
