From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.fltkhs
Date: Tue, 20 Nov 2018 13:26:29 +0000
Message-ID: <50828.r176761930@nixpkgs.nixlore.dev>
In-Reply-To: <50828@nixpkgs.nixlore.dev>
References: <50828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50828#pullrequestreview-176761930
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think that most of those changes should be made in `cabal2nix` to generate a proper Nix expression from the outset rather than to fix it up after the fact.
