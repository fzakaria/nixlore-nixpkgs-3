From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: configuration-ghc-8.0.x.nix: keep inline-c at 0.5.6.1
Date: Mon, 01 Jan 2018 14:25:20 +0000
Message-ID: <33271.c354655874@nixpkgs.nixlore.dev>
In-Reply-To: <33271@nixpkgs.nixlore.dev>
References: <33271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33271#issuecomment-354655874
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where should I place the inline-c_0_5_6_1 and inline-c-cpp_0_1_0_0 definitions?

Add the appropriate versions to the `extra-packages` section in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`. Then these versions will appear in `hackage-packages.nix` the next time we merge the update branch (i.e. every couple of days).
