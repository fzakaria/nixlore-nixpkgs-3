From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xmobar 0.22
Date: Sat, 11 Oct 2014 16:42:31 +0000
Message-ID: <4473.c58755807@nixpkgs.nixlore.dev>
In-Reply-To: <4473@nixpkgs.nixlore.dev>
References: <4473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4473#issuecomment-58755807
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but then we'd define some GHC-7.8.3-built package in haskellPackages_ghc6104, or something. That doesn't sound like a good idea. It's probably easiest to keep the attribute in all-packages.nix until we have a better way to override all those bloody dependencies.
