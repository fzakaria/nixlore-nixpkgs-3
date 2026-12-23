From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: mark broken
Date: Wed, 23 Dec 2026 19:05:35 +0000
Message-ID: <606578.patch.8e9db287dd3e@nixpkgs.nixlore.dev>
In-Reply-To: <606578@nixpkgs.nixlore.dev>
References: <606578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606578/commits/8e9db287dd3ea02254444570c9ecffc2c1396627
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages have not built successfully ever since the
haskell-updates merge right before branch-off. We had hoped for some of
these to be fixed during ZHF, but now it's time to eventually mark them
as broken. We used to do this before haskell-updates merges.
---
 .../configuration-hackage2nix/broken.yaml     |  397 +++++-
 .../transitive-broken.yaml                    |  276 +++++
 .../haskell-modules/hackage-packages.nix      | 1067 +++++++++++++++++
 3 files changed, 1739 insertions(+), 1 deletion(-)

[nixlore: this patch is 425565 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8e9db287dd3ea02254444570c9ecffc2c1396627.patch
