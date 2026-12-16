From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpak: 2.14.20 -> 2.14.22
Date: Wed, 16 Dec 2026 07:03:59 +0000
Message-ID: <603090.patch.9616dbef250f@nixpkgs.nixlore.dev>
In-Reply-To: <603090@nixpkgs.nixlore.dev>
References: <603090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603090/commits/9616dbef250f791c64ecb7209f65e1a16ec4a76c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpak/package.nix b/pkgs/by-name/cp/cpak/package.nix
index 577f796f237e..1cff791e89a1 100644
--- a/pkgs/by-name/cp/cpak/package.nix
+++ b/pkgs/by-name/cp/cpak/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cpak";
-  version = "2.14.20";
+  version = "2.14.22";
 
   src = fetchFromGitHub {
     owner = "Containerpak";
     repo = "cpak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ivVN6ccA/52cmA0IjsdQQxSAH4vE7MVVv5yzfv8lTOw=";
+    hash = "sha256-+cI4Fqv/2ENIkjNd9tt2aBDRrgULDT8pjwNiyP/nKGE=";
   };
 
   vendorHash = "sha256-lxRSKn7Edlw/lyHDJhkSMdSZsUxqwXIW8jwa/CIqWgM=";
