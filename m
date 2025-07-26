From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.toptica-lasersdk: 3.2.0 -> 3.3.0
Date: Sat, 26 Jul 2025 11:15:02 +0000
Message-ID: <428575.patch.50cb70e57fb1@nixpkgs.nixlore.dev>
In-Reply-To: <428575@nixpkgs.nixlore.dev>
References: <428575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428575/commits/50cb70e57fb185804de44a4b9fb2d3f23d3d2542
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/toptica-lasersdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/toptica-lasersdk/default.nix b/pkgs/development/python-modules/toptica-lasersdk/default.nix
index 6c7ccb9c252e..13ddab17b036 100644
--- a/pkgs/development/python-modules/toptica-lasersdk/default.nix
+++ b/pkgs/development/python-modules/toptica-lasersdk/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "toptica-lasersdk";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "toptica_lasersdk";
     inherit version;
-    hash = "sha256-UNazng4Za3CZeG7eDq0b+l7gmESEXIU8WMLWGGysmBg=";
+    hash = "sha256-VzgQCqfZP9JoFmotG0jPJpHMxLY+unNZqzxQGhtlYC4=";
   };
 
   build-system = [
