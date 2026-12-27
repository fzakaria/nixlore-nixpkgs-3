From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reproxy: 1.7.6 -> 1.7.8
Date: Sun, 27 Dec 2026 22:06:08 +0000
Message-ID: <608239.patch.b2239d47c3ad@nixpkgs.nixlore.dev>
In-Reply-To: <608239@nixpkgs.nixlore.dev>
References: <608239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608239/commits/b2239d47c3ada0155e4e18e5d9411166f2130da1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index 269b743b8441..9c7a3ceceea7 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "reproxy";
-  version = "1.7.6";
+  version = "1.7.8";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "umputun";
     repo = "reproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EjbwaGn7Llqqc6vPZKZ3qoMwwRUbNFuEM3AsXwXadSY=";
+    hash = "sha256-0abkBeMJ267OnmvVym1QhvrQONF+vC1oHAz5Xzobhw8=";
   };
 
   vendorHash = null;
