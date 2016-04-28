From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Thu, 28 Apr 2016 21:37:15 +0000
Message-ID: <15043.c215570557@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-215570557
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as the locations, I think `pkgs/default.nix` should be merged back into `pkgs/top-level/default.nix` (pure default arguments are usually helpful), and then `pkgs/impure.nix` can be moved to `top-level` as well, or else merged into the `default.nix` in the root directory (I can't say top-level, because that would be confusing).
