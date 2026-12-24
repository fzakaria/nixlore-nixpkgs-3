From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextvi: 7.9 -> 7.10
Date: Thu, 24 Dec 2026 08:17:22 +0000
Message-ID: <606812.patch.f63d2d264b06@nixpkgs.nixlore.dev>
In-Reply-To: <606812@nixpkgs.nixlore.dev>
References: <606812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606812/commits/f63d2d264b069f5c7b7e4f283d62272c8258d498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextvi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextvi/package.nix b/pkgs/by-name/ne/nextvi/package.nix
index 7df947f61c3c..4f151867ae77 100644
--- a/pkgs/by-name/ne/nextvi/package.nix
+++ b/pkgs/by-name/ne/nextvi/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextvi";
-  version = "7.9";
+  version = "7.10";
 
   src = fetchFromGitHub {
     owner = "kyx0r";
     repo = "nextvi";
     tag = finalAttrs.version;
-    hash = "sha256-MOZTgdfSHYGsrM0QU61dOTHjm4o3zx/PTJkuS9Q6ENY=";
+    hash = "sha256-iOx7cgnM9LbVgmDUOiGF9Xr2+5Ig3ZE8iXdaqh8f+yU=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
