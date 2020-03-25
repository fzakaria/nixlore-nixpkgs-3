From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atom: 1.42.0 -> 1.45.0; atom-beta: 1.43.0 -> 1.46.0
Date: Wed, 25 Mar 2020 06:30:07 +0000
Message-ID: <83340.patch.2e1f9da5c91a@nixpkgs.nixlore.dev>
In-Reply-To: <83340@nixpkgs.nixlore.dev>
References: <83340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83340/commits/2e1f9da5c91a8de094139dbc9ca4cfd612f84db4
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 0a7e362e75ad..2433bac8e7f9 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -3,14 +3,14 @@
 let
   versions = {
     atom = {
-      version = "1.42.0";
-      sha256 = "1ira528nwxi30jfwyivlac3wkkqb9d2z4jhxwq5m7mnpm5yli6jy";
+      version = "1.45.0";
+      sha256 = "1qgmygdahvh0gqr1liigbrf5ykqb0c57n3lxm31h3v9xrn9h3a04";
     };
 
     atom-beta = {
-      version = "1.43.0";
+      version = "1.46.0";
       beta = 0;
-      sha256 = "06if3w5hx7njmyal0012zawn8f5af1z4bjcbzj2c0gd15nlsgm95";
+      sha256 = "129s850njk1nia74r5i8hkp4jnqvdmv628zr5mm2x4mcrcx0bj2";
     };
   };
 
