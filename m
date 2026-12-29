From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] cargo-feature-combinations: 0.10.0 -> 0.11.0
Date: Tue, 29 Dec 2026 20:23:56 +0000
Message-ID: <609091.patch.55ac7cedc0d9@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/55ac7cedc0d95f76fdbf40022e69af68cdbf4d2f
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-feature-combinations/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-feature-combinations/package.nix b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
index 36792adb0add..020952a91a6e 100644
--- a/pkgs/by-name/ca/cargo-feature-combinations/package.nix
+++ b/pkgs/by-name/ca/cargo-feature-combinations/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cargo-feature-combinations";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "romnn";
     repo = "cargo-feature-combinations";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AUZS8HxgR97JQenjTqTUy+u7Qb1Kt+XKCpp+B51tkE8=";
+    hash = "sha256-VHJlFIZqM7ASij1rtzvrfUYnTiciJwt0z5SAR0w+jFc=";
   };
 
-  cargoHash = "sha256-iHpQH4B6UKr++1lP1KPq/UNTUFY22W+WMUrjfwU1vbo=";
+  cargoHash = "sha256-lsXAnS71uMmaemDD42TB6Kvd2DiFu7KPC6Q7EgySmFk=";
 
   passthru.updateScript = nix-update-script { };
 
