From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcgi: 2.4.7 -> 2.4.11
Date: Thu, 17 Dec 2026 17:20:31 +0000
Message-ID: <603848.patch.78e5889a8034@nixpkgs.nixlore.dev>
In-Reply-To: <603848@nixpkgs.nixlore.dev>
References: <603848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603848/commits/78e5889a80347a2411af9cd4f8f5791bd26a8f98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcgi/package.nix b/pkgs/by-name/fc/fcgi/package.nix
index 5a4563f84607..bb73bc937483 100644
--- a/pkgs/by-name/fc/fcgi/package.nix
+++ b/pkgs/by-name/fc/fcgi/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcgi";
-  version = "2.4.7";
+  version = "2.4.11";
 
   src = fetchFromGitHub {
     owner = "FastCGI-Archives";
     repo = "fcgi2";
     rev = finalAttrs.version;
-    hash = "sha256-uMYuVb68zHJgMUdgM/R9QIRCxrQdtVHWA/9IZOdktGc=";
+    hash = "sha256-aRsLyVOxbFp2LmQ7VyEBbnOaisG4Nob+R9dusOIxv8o=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
