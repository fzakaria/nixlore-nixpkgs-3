From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] darkplaces: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:18 +0000
Message-ID: <604439.patch.d2288f89db1e@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/d2288f89db1e00ae462774a524d02a0161ea0e60
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darkplaces/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/darkplaces/package.nix b/pkgs/by-name/da/darkplaces/package.nix
index b6c7c21f6ed7..dcb31a9b9b5f 100644
--- a/pkgs/by-name/da/darkplaces/package.nix
+++ b/pkgs/by-name/da/darkplaces/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation {
   pname = "darkplaces";
-  version = "20140513-unstable-2026-01-22";
+  version = "0-unstable-2026-01-22";
 
   src = fetchFromGitHub {
     owner = "DarkPlacesEngine";
