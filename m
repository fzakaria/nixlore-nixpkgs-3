From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] Synchronize Haskell infrastructure with master.
Date: Thu, 28 Mar 2019 17:59:11 +0000
Message-ID: <58498.patch.7aee383fa876@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/7aee383fa87624485b300695a4a1d1c1dc751754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/8.6.3.nix      |    2 +-
 .../haskell-modules/configuration-common.nix  |   13 +-
 .../configuration-ghc-8.2.x.nix               |    7 +-
 .../configuration-ghc-8.4.x.nix               |   11 +-
 .../configuration-hackage2nix.yaml            |  142 +-
 .../haskell-modules/hackage-packages.nix      | 3401 ++++++++++++-----
 .../development/haskell-modules/stack-hook.sh |    6 +-
 pkgs/top-level/haskell-packages.nix           |   24 +-
 8 files changed, 2479 insertions(+), 1127 deletions(-)

[nixlore: this patch is 294570 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/ghc/8.6.3.nix b/pkgs/development/compilers/ghc/8.6.3.nix
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/stack-hook.sh b/pkgs/development/haskell-modules/stack-hook.sh
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7aee383fa87624485b300695a4a1d1c1dc751754.patch
