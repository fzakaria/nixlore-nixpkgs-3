From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: mark broken
Date: Wed, 23 Dec 2026 20:02:27 +0000
Message-ID: <606601.patch.6c53a64100aa@nixpkgs.nixlore.dev>
In-Reply-To: <606601@nixpkgs.nixlore.dev>
References: <606601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606601/commits/6c53a64100aaf58fb60f26319bdeef11290b8cf7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml     |  392 +++++-
 .../transitive-broken.yaml                    |  276 +++++
 .../haskell-modules/hackage-packages.nix      | 1057 +++++++++++++++++
 3 files changed, 1724 insertions(+), 1 deletion(-)

[nixlore: this patch is 421484 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6c53a64100aaf58fb60f26319bdeef11290b8cf7.patch
