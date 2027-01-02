From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] otto-matic: fix license
Date: Sat, 02 Jan 2027 09:40:43 +0000
Message-ID: <610496.patch.10b4b5eafc6d@nixpkgs.nixlore.dev>
In-Reply-To: <610496@nixpkgs.nixlore.dev>
References: <610496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610496/commits/10b4b5eafc6d054aa656bd00ecb3abed6011768b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otto-matic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ot/otto-matic/package.nix b/pkgs/by-name/ot/otto-matic/package.nix
index c2b01940cf4b..6062a068d0b5 100644
--- a/pkgs/by-name/ot/otto-matic/package.nix
+++ b/pkgs/by-name/ot/otto-matic/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Port of Otto Matic, a 2001 Macintosh game by Pangea Software, for modern operating systems";
     homepage = "https://github.com/jorio/OttoMatic";
-    license = lib.licenses.cc-by-sa-40;
+    license = lib.licenses.cc-by-nc-sa-40;
     maintainers = with lib.maintainers; [ lux ];
     platforms = lib.platforms.linux;
     mainProgram = "OttoMatic";
