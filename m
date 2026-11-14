From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kargo: 1.11.4 -> 1.12.10
Date: Sat, 14 Nov 2026 10:51:20 +0000
Message-ID: <588070.patch.7ed61b96b49b@nixpkgs.nixlore.dev>
In-Reply-To: <588070@nixpkgs.nixlore.dev>
References: <588070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588070/commits/7ed61b96b49b30ebd5a645b0ea88d57b8c346ed7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kargo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kargo/package.nix b/pkgs/by-name/ka/kargo/package.nix
index 77c795915dca..c24d29d83a79 100644
--- a/pkgs/by-name/ka/kargo/package.nix
+++ b/pkgs/by-name/ka/kargo/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kargo";
-  version = "1.11.4";
+  version = "1.12.10";
 
   src = fetchFromGitHub {
     owner = "akuity";
     repo = "kargo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z3Gtza2mLa/ii4a9/D+AwBzixFVV7wuHJQABplXD90Y=";
+    hash = "sha256-dbKK/HDwEtrFBoiLEeZd9eAIE4icrVGAhg7owDGlKQI=";
   };
 
-  vendorHash = "sha256-G0YMzEZdMueR9u/xi5J7Ne2TM2kkDk9BEZrT0cMR7fk=";
+  vendorHash = "sha256-kZvPtUuh2cRsQOOaUcC/ju3EcFsXFoM+BSmsNy6tC/g=";
 
   subPackages = [ "cmd/cli" ];
 
