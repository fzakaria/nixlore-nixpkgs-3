From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lsfg-vk-ui: 2.0.0 -> 2.1.0
Date: Mon, 21 Dec 2026 20:22:27 +0000
Message-ID: <605692.patch.f1a26ae68d61@nixpkgs.nixlore.dev>
In-Reply-To: <605692@nixpkgs.nixlore.dev>
References: <605692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605692/commits/f1a26ae68d619c3d241c1f61446838f5472a763c
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsfg-vk-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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
