From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalingo: 1.53.0 -> 1.54.0
Date: Fri, 18 Dec 2026 14:34:56 +0000
Message-ID: <604234.patch.f39f211a665f@nixpkgs.nixlore.dev>
In-Reply-To: <604234@nixpkgs.nixlore.dev>
References: <604234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604234/commits/f39f211a665f73c8abb006b16ac56bb88a5e2fc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalingo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
index be98b27aad3f..3bfbb0931da0 100644
--- a/pkgs/by-name/sc/scalingo/package.nix
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "scalingo";
-  version = "1.53.0";
+  version = "1.54.0";
 
   src = fetchFromGitHub {
     owner = "scalingo";
     repo = "cli";
     rev = version;
-    hash = "sha256-MM2H7hUuYCdl0be1Bij5KemM+MvXnQSuOKxCMyD3LE8=";
+    hash = "sha256-q8isetRXppwZH86Ri7W9BCyxzCx5zuPdq3fTHBJNTZU=";
   };
 
   vendorHash = null;
