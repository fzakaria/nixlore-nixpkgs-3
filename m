From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Tue, 11 Jul 2017 16:42:45 +0000
Message-ID: <27196.c314503226@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-314503226
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti (2) needs to be fixed in cabal2nix https://github.com/NixOS/cabal2nix/blob/6e90100bb68fcab84d862826622c72f3dc83a020/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L164 as it overrides `installPhase`.
