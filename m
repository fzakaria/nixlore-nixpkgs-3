From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quint: 0.35.0 -> 0.35.1
Date: Fri, 25 Dec 2026 22:27:40 +0000
Message-ID: <607421.patch.1efa42b8dbfb@nixpkgs.nixlore.dev>
In-Reply-To: <607421@nixpkgs.nixlore.dev>
References: <607421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607421/commits/1efa42b8dbfbe3ab179a8cbfa30958552cbdf68d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
index 3f7849e0c1d6..9aa6269756ac 100644
--- a/pkgs/by-name/qu/quint/package.nix
+++ b/pkgs/by-name/qu/quint/package.nix
@@ -18,7 +18,7 @@
 }:
 
 let
-  version = "0.35.0";
+  version = "0.35.1";
   apalacheVersion = "0.62.4";
   evaluatorVersion = "0.8.0";
 
@@ -34,7 +34,7 @@ let
     owner = "quint-co";
     repo = "quint";
     tag = "v${version}";
-    hash = "sha256-JUddMFMHoCHRcADCbGKNLz5FdfNpNVm8B9vx1UgNJaI=";
+    hash = "sha256-kcWYE+YWfApOTBzyICZsrYnHJBFjfodq85PD+rHDDPo=";
   };
 
   # Build the Quint CLI from source
@@ -44,7 +44,7 @@ let
 
     sourceRoot = "${src.name}/quint";
 
-    npmDepsHash = "sha256-2/jSErJ1uQpsmn5bke3G5vwx4Epc59vw8unGYB9gazo=";
+    npmDepsHash = "sha256-o8zTafJXinbNlJZrFoYaX58CKzV1B7WgfUB6JdNf1eA=";
 
     npmBuildScript = "compile";
 
