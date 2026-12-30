From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwatch: 0.4.2 -> 0.4.3
Date: Wed, 30 Dec 2026 22:21:24 +0000
Message-ID: <609590.patch.71b7943abed5@nixpkgs.nixlore.dev>
In-Reply-To: <609590@nixpkgs.nixlore.dev>
References: <609590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609590/commits/71b7943abed5b9f3d6d23daa9d1e8a8a046984fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hw/hwatch/package.nix b/pkgs/by-name/hw/hwatch/package.nix
index da30656b6e1e..5f269ffd8905 100644
--- a/pkgs/by-name/hw/hwatch/package.nix
+++ b/pkgs/by-name/hw/hwatch/package.nix
@@ -12,16 +12,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "hwatch";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "blacknon";
     repo = "hwatch";
     tag = finalAttrs.version;
-    hash = "sha256-ic83D46CGDWRqcNJt/KcMEsnKj6rO/LsTNm247YK/Qs=";
+    hash = "sha256-4Dgaf5UqcE/FDifoVlSWa8agf1VBrr9aJ/1NaryX3aw=";
   };
 
-  cargoHash = "sha256-xJZpZPhjU81cb00O/FE0QGOsRKY9BG4oGMk2jNy2skw=";
+  cargoHash = "sha256-QB7+Xx7nCVXCgu333AqW2gLBz1AetlA4NAtOERSQIDk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
