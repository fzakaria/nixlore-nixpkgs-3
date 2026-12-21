From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lsfg-vk: 2.0.0 -> 2.1.0
Date: Mon, 21 Dec 2026 20:22:26 +0000
Message-ID: <605692.patch.9ddd6e16f94f@nixpkgs.nixlore.dev>
In-Reply-To: <605692@nixpkgs.nixlore.dev>
References: <605692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605692/commits/9ddd6e16f94fbf19449b4cacf23ea32992e6f150
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsfg-vk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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
