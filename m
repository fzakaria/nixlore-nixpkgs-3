From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.numcodecs: add meta.chanelog
Date: Sat, 26 Dec 2026 21:45:29 +0000
Message-ID: <607784.patch.ef84201fe4f1@nixpkgs.nixlore.dev>
In-Reply-To: <607784@nixpkgs.nixlore.dev>
References: <607784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607784/commits/ef84201fe4f15b75d4c5c1d1eeef5747d4b7f05e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 577178482c0556f48a397fca2b155d86ad0637ab)
---
 pkgs/development/python-modules/numcodecs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
index f9d1471ef291..cb929017b2fb 100644
--- a/pkgs/development/python-modules/numcodecs/default.nix
+++ b/pkgs/development/python-modules/numcodecs/default.nix
@@ -84,6 +84,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/zarr-developers/numcodecs";
+    changelog = "https://github.com/zarr-developers/numcodecs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     description = "Buffer compression and transformation codecs for use in data storage and communication applications";
     maintainers = with lib.maintainers; [ doronbehar ];
