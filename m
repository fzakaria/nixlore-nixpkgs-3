From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-sdr: init at 0.0.9 (and patch armadillo's buildInputs)
Date: Thu, 20 Jul 2017 21:33:38 +0000
Message-ID: <27505.c316836514@nixpkgs.nixlore.dev>
In-Reply-To: <27505@nixpkgs.nixlore.dev>
References: <27505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27505#issuecomment-316836514
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the commit history for our armadillo derivation I just realized that this should have been fixed long ago, but I accidentally reverted it: https://github.com/NixOS/nixpkgs/commits/82e760a3d613ec9e82ab48131f8b94b1119dc535/pkgs/development/libraries/armadillo/default.nix
