From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ketch: 0.22.0 -> 0.22.1
Date: Wed, 16 Dec 2026 09:28:35 +0000
Message-ID: <603123.patch.8f57d778bfaa@nixpkgs.nixlore.dev>
In-Reply-To: <603123@nixpkgs.nixlore.dev>
References: <603123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603123/commits/8f57d778bfaa040d433d388b6b5fbec3523a4267
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/ketch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
index e3274efea44f..63e2f52c33c6 100644
--- a/pkgs/by-name/ke/ketch/package.nix
+++ b/pkgs/by-name/ke/ketch/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ketch";
-  version = "0.22.0";
+  version = "0.22.1";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "1broseidon";
     repo = "ketch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zHjqaatsaItIkgtwh6sqlEJ7oAWbLQrbgJetL8M+h1k=";
+    hash = "sha256-7V30zW6Zg48LBdJ3Qu8MAf0uL96B0SNzRsh2CuVoMuA=";
   };
 
   vendorHash = "sha256-ixmodeSZIWoJXLP2XvyktYpGgVEpeWLnSd4/kT+s+iw=";
