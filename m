From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris: fix building on GHC 7.8
Date: Sat, 18 Apr 2015 19:04:45 +0000
Message-ID: <7444.c94191937@nixpkgs.nixlore.dev>
In-Reply-To: <7444@nixpkgs.nixlore.dev>
References: <7444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7444#issuecomment-94191937
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, `cabal2nix` can no longer generate the package set for GHC 7.8.4 right now. To do that, one would have to use https://github.com/NixOS/cabal2nix/commit/44d5592e41e34452e58646070828ba4ee75831a8 with https://github.com/NixOS/cabal2nix/commit/9216d9b97a65b8d934758a0cc84061f2469b360f removed first. Since the new 7.10.1 set will be committed tomorrow, I'd prefer to avoid other updates prior to that to avoid merge conflicts, though. I've already made some changes to Idris in the update branch that look similar to yours.
