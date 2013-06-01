From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] grouped heimdal versions in all_packages.nix
Date: Sat, 01 Jun 2013 09:38:04 +0000
Message-ID: <582.patch.bacf63bd9d20@nixpkgs.nixlore.dev>
In-Reply-To: <582@nixpkgs.nixlore.dev>
References: <582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582/commits/bacf63bd9d201a05f9249e7f861dce3f29f40343
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47095fb84ee3..855f8d4b8bfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4091,14 +4091,14 @@ let
 
   heimdal = heimdal_1_5_2;
 
-  harfbuzz = callPackage ../development/libraries/harfbuzz { };
-
-  hawknl = callPackage ../development/libraries/hawknl { };
-
   heimdal_1_3_3 = callPackage ../development/libraries/kerberos/heimdal.nix { };
 
   heimdal_1_5_2 = callPackage ../development/libraries/kerberos/heimdal-1.5.2.nix { };
 
+  harfbuzz = callPackage ../development/libraries/harfbuzz { };
+
+  hawknl = callPackage ../development/libraries/hawknl { };
+
   herqq = callPackage ../development/libraries/herqq { };
 
   hspell = callPackage ../development/libraries/hspell { };
