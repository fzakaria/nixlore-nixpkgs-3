From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: 1.4.6 -> 1.4.7
Date: Wed, 16 Dec 2026 21:15:43 +0000
Message-ID: <603409.patch.c66d04f7ca62@nixpkgs.nixlore.dev>
In-Reply-To: <603409@nixpkgs.nixlore.dev>
References: <603409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603409/commits/c66d04f7ca624fad1962a01ca4ec0a50dd3a46db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 847ad949f16002f9ba021b7fde3aeaf92f882010)
---
 pkgs/by-name/rh/rhash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index 0f37c334af04..4b39a40113a3 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.4.6";
+  version = "1.4.7";
   pname = "rhash";
 
   src = fetchFromGitHub {
     owner = "rhash";
     repo = "RHash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9/kFI38PG3AKsdDqEV/wEzSel9IlQQ/pvOyhU/N/aV0=";
+    hash = "sha256-zTU5cPl6VCRP2cb9ZPQLb/Nm6UwKEuwTsZSIbKHm5yY=";
   };
 
   nativeBuildInputs = [ which ];
