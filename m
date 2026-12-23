From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite_orm: 1.9.1 -> 1.10
Date: Wed, 23 Dec 2026 14:05:50 +0000
Message-ID: <606420.patch.49dfa727f125@nixpkgs.nixlore.dev>
In-Reply-To: <606420@nixpkgs.nixlore.dev>
References: <606420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606420/commits/49dfa727f1254f1ea7ba043d3f8a680a7fc784fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlite_orm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite_orm/package.nix b/pkgs/by-name/sq/sqlite_orm/package.nix
index 0d77b9fb7148..c834607635d5 100644
--- a/pkgs/by-name/sq/sqlite_orm/package.nix
+++ b/pkgs/by-name/sq/sqlite_orm/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sqlite_orm";
-  version = "1.9.1";
+  version = "1.10";
 
   src = fetchFromGitHub {
     owner = "fnc12";
     repo = "sqlite_orm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tlmUYHH0V4qsKSTdrg/OrS9eOEseIDAIU/HN8YK36go=";
+    hash = "sha256-KXbcN9862q2LsXfq7v8nj/2Rkfn8m99/uC+zuIgo3ks=";
   };
 
   nativeBuildInputs = [
