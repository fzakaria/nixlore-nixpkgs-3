From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] hackage2nix.yaml: update the comment that documents 'default-package-overrides'
Date: Sun, 05 Jan 2020 13:31:46 +0000
Message-ID: <76982.patch.2c1f974db56a@nixpkgs.nixlore.dev>
In-Reply-To: <76982@nixpkgs.nixlore.dev>
References: <76982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76982/commits/2c1f974db56a7cf10afd20330138f7415dc2c41b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix.yaml            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 9c07a75c5285..2d144651bc00 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -63,7 +63,9 @@ core-packages:
 # at version 1.4.6.0 and `aeson_1_5_0_0` at version 1.5.0.0.
 #
 # WARNING: This list is generated semiautomatically based on the most recent
-# LTS package set.  DO NOT EDIT BY HAND!
+# LTS package set. If you want to add entries to it, you must do so before the
+# comment saying "# LTS Haskell x.y". Any changes after that commend will be
+# lost the next time `update-stackage.sh` runs.
 default-package-overrides:
   # LTS Haskell 14.20
   - abstract-deque ==0.3
