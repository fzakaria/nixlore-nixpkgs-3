From: "Yuriy Taraday" <yuriy@taraday.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orion-browser: 151 -> 154
Date: Sun, 20 Dec 2026 15:21:03 +0000
Message-ID: <605086.patch.08a61c3a27e7@nixpkgs.nixlore.dev>
In-Reply-To: <605086@nixpkgs.nixlore.dev>
References: <605086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605086/commits/08a61c3a27e72fa23949a49ad47112ec949f2c7e
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orion-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orion-browser/package.nix b/pkgs/by-name/or/orion-browser/package.nix
index 0a6bf469d4c4..f348a053f791 100644
--- a/pkgs/by-name/or/orion-browser/package.nix
+++ b/pkgs/by-name/or/orion-browser/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "orion-browser";
-  version = "151";
+  version = "154";
 
   src = fetchurl {
     url = "https://cdn.kagi.com/updates/26_0/${finalAttrs.version}.zip";
-    hash = "sha256-d6Va5mwN+ulAaFbo4dIKENzQammRdfkFnqOV2zmPgQA=";
+    hash = "sha256-yB6BOG6Px8apbJEcWdAaLeaOo2wagPTqbUvnla7MRB8=";
   };
 
   strictDeps = true;
