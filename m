From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.7.2 -> 1.7.3
Date: Thu, 24 Dec 2026 09:29:31 +0000
Message-ID: <606827.patch.084706a2597a@nixpkgs.nixlore.dev>
In-Reply-To: <606827@nixpkgs.nixlore.dev>
References: <606827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606827/commits/084706a2597af7090bcd23af7fe9403f812ad1a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CyberTimon/RapidRAW/releases/tag/v1.7.3
(cherry picked from commit b41bdd89aac38d68b7b57d512fcc72bbcd674607)
---
 pkgs/by-name/ra/rapidraw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 44bc452cda76..3860864129e5 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -61,13 +61,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mKxYpq8Z+DFyLt8TQtyRhJScDZgRxoUZBSELYaoXHSg=";
+    hash = "sha256-pbnXF6aCZlHL1EG7OtHMxA2uu7lD3t9Xe/meaBU/9B4=";
   };
 
   cargoHash = "sha256-JRq7IdNsrL+vpVP23Q/ONDFgBVm4T+79+DbW/OaVYB8=";
