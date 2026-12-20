From: "GabrielMatozo" <gabriel@matozo.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] gronx: fix source hash
Date: Sun, 20 Dec 2026 13:44:01 +0000
Message-ID: <605067.patch.23de34c3c723@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/23de34c3c723fc7dbfd6cfcdaf21995d15b497f7
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gronx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 08abe2d28a4e..6f769ce2650e 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GabrielMatozo";
     repo = "gronx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5gqvvSZ4TI5lcodXy2wYAFeTPUCmQosh7vrw2dmOMvs=";
+    hash = "sha256-+zKO2dnw+u4hi0KmQD2TVwAYbMtXh3Jljkx4Jr2vCuY=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
