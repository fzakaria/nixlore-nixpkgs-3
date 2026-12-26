From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mango: 0.19.21 -> 0.19.22
Date: Sat, 26 Dec 2026 08:59:40 +0000
Message-ID: <607555.patch.76d30d65dfba@nixpkgs.nixlore.dev>
In-Reply-To: <607555@nixpkgs.nixlore.dev>
References: <607555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607555/commits/76d30d65dfba96cabea618c9e06dd4ab9ae4c77f
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index e63e765b43d7..faddf3953a7d 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.19.21";
+  version = "0.19.22";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-Xbeg/HmY3GVfCH63cfySX6qmfoXMCKESu2BpFIvPOvI=";
+    hash = "sha256-9jrjoAAR0qNKWTUwBXi9e7+XfRf5Myp0zChMDk5tzvU=";
   };
 
   nativeBuildInputs = [
