From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.charrua: 3.2.1 -> 3.3.0
Date: Wed, 16 Dec 2026 15:42:04 +0000
Message-ID: <603240.patch.6b258a89a923@nixpkgs.nixlore.dev>
In-Reply-To: <603240@nixpkgs.nixlore.dev>
References: <603240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603240/commits/6b258a89a92320a8c11989d11892ff9de8c56e85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/charrua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/charrua/default.nix b/pkgs/development/ocaml-modules/charrua/default.nix
index 7ada84a15bba..14ba31438346 100644
--- a/pkgs/development/ocaml-modules/charrua/default.nix
+++ b/pkgs/development/ocaml-modules/charrua/default.nix
@@ -11,7 +11,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "charrua";
-  version = "3.2.1";
+  version = "3.3.0";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildDunePackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/mirage/charrua/releases/download/v${finalAttrs.version}/charrua-${finalAttrs.version}.tbz";
-    hash = "sha256-I/66d92SSIPTNgWiS0Quvmzoc+ZzvGNMLHuLgoQ8PgU=";
+    hash = "sha256-nslDlmaJL8TMn7Cycc2/YIamfVX9FgW6AQ4+Y5+B5oA=";
   };
 
   propagatedBuildInputs = [
