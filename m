From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lsfg-vk{-ui}: 2.0.0 -> 2.1.0
Date: Mon, 21 Dec 2026 20:22:26 +0000
Message-ID: <605692.patch.79600eb79b3c@nixpkgs.nixlore.dev>
In-Reply-To: <605692@nixpkgs.nixlore.dev>
References: <605692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605692/commits/79600eb79b3c65cbac4c415681036c34ac6d1bf4
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsfg-vk-ui/package.nix | 4 ++--
 pkgs/by-name/ls/lsfg-vk/package.nix    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ls/lsfg-vk-ui/package.nix b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
index 0c6bbe758e0f..bfa9de851dc7 100644
--- a/pkgs/by-name/ls/lsfg-vk-ui/package.nix
+++ b/pkgs/by-name/ls/lsfg-vk-ui/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lsfg-vk-ui";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchgit {
     url = "https://git.lsfg-vk.dev/lsfg-vk.git";
     tag = finalAttrs.version;
-    hash = "sha256-vp0/adJdVV73C2RFjcEE90KjWiZJQhiqqOlYQ89RG+Y=";
+    hash = "sha256-ESEhMBocJssqVzHKRC5w+AnSwo3b4SBgnp1VVxwCoqk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ls/lsfg-vk/package.nix b/pkgs/by-name/ls/lsfg-vk/package.nix
index 9b6fa9d0ce85..0b8749ab22d9 100644
--- a/pkgs/by-name/ls/lsfg-vk/package.nix
+++ b/pkgs/by-name/ls/lsfg-vk/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lsfg-vk";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchgit {
     url = "https://git.lsfg-vk.dev/lsfg-vk.git";
     tag = finalAttrs.version;
-    hash = "sha256-vp0/adJdVV73C2RFjcEE90KjWiZJQhiqqOlYQ89RG+Y=";
+    hash = "sha256-ESEhMBocJssqVzHKRC5w+AnSwo3b4SBgnp1VVxwCoqk=";
   };
 
   nativeBuildInputs = [
