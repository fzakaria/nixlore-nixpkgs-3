From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{changelog-d,dconf2nix}: Propagate maintainers
Date: Fri, 18 Dec 2026 13:45:43 +0000
Message-ID: <594070.c7842210671@nixpkgs.nixlore.dev>
In-Reply-To: <594070@nixpkgs.nixlore.dev>
References: <594070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070#issuecomment-7842210671
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The maintainer attribute could also be inserted into the expressions directly using `cabal2nix`'s `--maintainer` flag. Maybe that's feasible, especially if an update script exists.

Thanks for the hint! I've changed the update script and removed the override for `dconf2nix`. For `changelog-d` it seems like Claude is our update script going by the commit history :|
