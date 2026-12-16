From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] app2unit: 1.4.4 -> 1.5.3
Date: Wed, 16 Dec 2026 22:48:29 +0000
Message-ID: <603438.patch.4052a87a7f32@nixpkgs.nixlore.dev>
In-Reply-To: <603438@nixpkgs.nixlore.dev>
References: <603438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603438/commits/4052a87a7f32f2069be33a9729e19692f847493f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e28053fa469791b00d30d2487bcd527810d62b32)
---
 pkgs/by-name/ap/app2unit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/app2unit/package.nix b/pkgs/by-name/ap/app2unit/package.nix
index 2f36b08d3401..999008df09ca 100644
--- a/pkgs/by-name/ap/app2unit/package.nix
+++ b/pkgs/by-name/ap/app2unit/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "app2unit";
-  version = "1.4.4";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "Vladimir-csp";
     repo = "app2unit";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-TIY+/9ekGub+10uyqXy5aYU+2NLysMtaQnD1PIjBCFA=";
+    sha256 = "sha256-S8EIwRDM/OwLM7isTgimjwpWLTpgjJVrQp5HvQsNbVo=";
   };
 
   passthru.updateScript = nix-update-script { };
