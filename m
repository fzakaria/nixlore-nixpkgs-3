From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spruce: 1.35.31 -> 1.35.32
Date: Tue, 29 Dec 2026 04:47:41 +0000
Message-ID: <608805.patch.4e2c606bde87@nixpkgs.nixlore.dev>
In-Reply-To: <608805@nixpkgs.nixlore.dev>
References: <608805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608805/commits/4e2c606bde87e9ab927c5ef50bead265220b8886
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spruce/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spruce/package.nix b/pkgs/by-name/sp/spruce/package.nix
index fc215bac80ce..470ad7591402 100644
--- a/pkgs/by-name/sp/spruce/package.nix
+++ b/pkgs/by-name/sp/spruce/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "spruce";
-  version = "1.35.31";
+  version = "1.35.32";
 
   src = fetchFromGitHub {
     owner = "geofffranks";
     repo = "spruce";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LOpgixWrXP1AH1xPxVSaFk3/hBM6Yr1vbF7kKRK3rEo=";
+    hash = "sha256-zQHPf2zOZI/2el9Y7gbCXtwArz4jDOW0OW2AVugTXgA=";
   };
 
   vendorHash = null;
