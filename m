From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nilaway: 0-unstable-2025-03-07 -> 0-unstable-2026-12-13
Date: Mon, 14 Dec 2026 13:30:20 +0000
Message-ID: <602321.patch.b8c707d93740@nixpkgs.nixlore.dev>
In-Reply-To: <602321@nixpkgs.nixlore.dev>
References: <602321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602321/commits/b8c707d9374096259cae65eb7c0468ed9603aa30
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nilaway/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nilaway/package.nix b/pkgs/by-name/ni/nilaway/package.nix
index f1058eabd10a..758555e32f14 100644
--- a/pkgs/by-name/ni/nilaway/package.nix
+++ b/pkgs/by-name/ni/nilaway/package.nix
@@ -7,18 +7,18 @@
 
 buildGoLatestModule {
   pname = "nilaway";
-  version = "0-unstable-2025-03-07";
+  version = "0-unstable-2026-12-13";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "uber-go";
     repo = "nilaway";
-    rev = "19305c7c699bd0d370acd26d6769df1d7af8fb29";
-    hash = "sha256-99L9dF76vZbh1NdXtKu5Bcnnca94Roybm3q18SDmZAk=";
+    rev = "e1d86f105b6d1df2557354f64289c69d4c257964";
+    hash = "sha256-SIMu7aBNauRF7tDIP2xvlagNdGFdQ3dYPI6G5Tv7Nmk=";
   };
 
-  vendorHash = "sha256-pthCLpy5pISKwdmeaJxPq8BxJLUwLwS2/hGMBt6/O4I=";
+  vendorHash = "sha256-zI8rEKJ6VcVXJ6Oml34cQyM6crkDVYLuaO9FJgWn0Kg=";
 
   subPackages = [ "cmd/nilaway" ];
   excludedPackages = [ "tools" ];
