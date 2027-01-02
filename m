From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sys4lang: 0.10.0 -> 0.11.0
Date: Sat, 02 Jan 2027 13:04:44 +0000
Message-ID: <610541.patch.7f6550aedf14@nixpkgs.nixlore.dev>
In-Reply-To: <610541@nixpkgs.nixlore.dev>
References: <610541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610541/commits/7f6550aedf1461f1cdf936380e7c9e7019e53902
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sys4lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sys4lang/package.nix b/pkgs/by-name/sy/sys4lang/package.nix
index a073f51e550f..8a45c006aa79 100644
--- a/pkgs/by-name/sy/sys4lang/package.nix
+++ b/pkgs/by-name/sy/sys4lang/package.nix
@@ -8,7 +8,7 @@
 
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "sys4lang";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     owner = "kichikuou";
     repo = "sys4lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I/O1yTzmsUMVpQlzJ05OLDvADp8T01tovDQ3F5z27F8=";
+    hash = "sha256-SoTBIm8zCJ04SFQVOs1zgQ96swuIG7VNciINo+dtAPk=";
   };
 
   nativeBuildInputs = [ ocamlPackages.menhir ];
