From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alp: 1.2.0 -> 2.0.0
Date: Fri, 25 Dec 2026 15:26:22 +0000
Message-ID: <607256.patch.f57c286d71d6@nixpkgs.nixlore.dev>
In-Reply-To: <607256@nixpkgs.nixlore.dev>
References: <607256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607256/commits/f57c286d71d68bf144842a6426b2b323f594aeba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f17abecf63dc8b48187c8438e86ec69395837ae)
---
 pkgs/by-name/al/alp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
index 70820e6de4a7..d13b249ecfb4 100644
--- a/pkgs/by-name/al/alp/package.nix
+++ b/pkgs/by-name/al/alp/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "alp";
-  version = "1.2.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "gernotfeichter";
     repo = "alp";
     tag = finalAttrs.version;
-    hash = "sha256-ITrvSKjRCNwUuFYrK0+D4bmSqEG7/7NPMLMaitxZgKM=";
+    hash = "sha256-FoGsa8z3XIbAME0AGCAYLTpSPMHYySdNJPcBaqgQ7CE=";
   };
-  vendorHash = "sha256-JTm40N0x5ucLbmS6fEsrGUNJy5rqjPUSOU+CXzAcGEw=";
+  vendorHash = "sha256-vhFXh0VaWwS/MQ40n+y6J6Iuljf+yTSP3w6l/tGHfKY=";
 
   sourceRoot = "${finalAttrs.src.name}/linux";
 
