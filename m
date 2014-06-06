From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC in nix-shell --pure still picks up ~/.ghc related files
Date: Fri, 06 Jun 2014 16:52:45 +0000
Message-ID: <2851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2851
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My colleague was trying to use Nix with GHC, but had ~/.ghc lying around. This causes all sorts of `ghc-pkg check` problems. Removing `~/.ghc` fixes the problem.

Apologies for the poor info on this bug report, mostly reporting as a reminder to (at least) myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2851
