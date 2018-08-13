From: "Free Potion" <42352817+freepotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivan: add myself as maintainer
Date: Mon, 13 Aug 2018 18:27:45 +0000
Message-ID: <44992.patch.a6781fabc160@nixpkgs.nixlore.dev>
In-Reply-To: <44992@nixpkgs.nixlore.dev>
References: <44992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44992/commits/a6781fabc160271a46852d85e748df82949062fc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 pkgs/games/ivan/default.nix     | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2ca02c20c5c6..48264a423a53 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1382,6 +1382,11 @@
     github = "fps";
     name = "Florian Paul Schmidt";
   };
+  freepotion = {
+    email = "freepotion@protonmail.com";
+    github = "freepotion";
+    name = "Free Potion";
+  };
   Fresheyeball = {
     email = "fresheyeball@gmail.com";
     github = "fresheyeball";
diff --git a/pkgs/games/ivan/default.nix b/pkgs/games/ivan/default.nix
index 54aa27220923..07b67fa63978 100644
--- a/pkgs/games/ivan/default.nix
+++ b/pkgs/games/ivan/default.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation rec {
     homepage = https://attnam.com/;
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [];
+    maintainers = with maintainers; [freepotion];
   };
 }
