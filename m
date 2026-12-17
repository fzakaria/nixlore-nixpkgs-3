From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 1.66.2 -> 1.66.3
Date: Thu, 17 Dec 2026 11:55:41 +0000
Message-ID: <603653.patch.cfe5b4f9f447@nixpkgs.nixlore.dev>
In-Reply-To: <603653@nixpkgs.nixlore.dev>
References: <603653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603653/commits/cfe5b4f9f447b9b0cf975d20ac9dc7a3e4ea948f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d0ffc3e1889087219fa757e9e2251679a9178c2)
---
 pkgs/by-name/ma/mago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 616e47039e63..3dfa7c0042fd 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -13,18 +13,18 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "1.66.2";
+  version = "1.66.3";
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = finalAttrs.version;
-    hash = "sha256-PejtgVG3xRRibHf0qBYT1srIwidOgiXmXHKIIrwL7Y0=";
+    hash = "sha256-1CFCmTsQ6Uu4vfvj7Vqf+y/RijhKHL+sYPLXT38Bijk=";
     forceFetchGit = true; # Does not download all files otherwise
   };
 
-  cargoHash = "sha256-VkYUU+iHas7b1qPVWswh/TAOrxOyXxvkMuSh6jd9bKo=";
+  cargoHash = "sha256-isOc5BWgzcQFcQwOOwVjswTvQYilbRG8NxIs3f89eX4=";
 
   env = {
     # Get openssl-sys to use pkg-config
