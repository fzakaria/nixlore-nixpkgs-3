From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages_ghc782, Darwin and dynamic linking
Date: Thu, 17 Apr 2014 09:28:56 +0000
Message-ID: <2280.c40696605@nixpkgs.nixlore.dev>
In-Reply-To: <2280@nixpkgs.nixlore.dev>
References: <2280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2280#issuecomment-40696605
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also committed that patch in https://github.com/peti/nixpkgs/commit/ac351040dea48fbd152607b94d5a3abbc6c9c7c6. If the Hydra builds at http://hydra.nixos.org/jobset/nixpkgs/haskell-updates verify that this change doesn't break anything on Linux, I'll merge it to `master` ASAP.
