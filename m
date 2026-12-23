From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgrouting: 4.0.3 -> 4.1.0
Date: Wed, 23 Dec 2026 19:33:04 +0000
Message-ID: <606590.patch.be92bdc81c4d@nixpkgs.nixlore.dev>
In-Reply-To: <606590@nixpkgs.nixlore.dev>
References: <606590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606590/commits/be92bdc81c4d5f81a199351e1e7ec55a2d09044f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgrouting.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
index 024d44da22ec..43f3e62cf9d8 100644
--- a/pkgs/servers/sql/postgresql/ext/pgrouting.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
@@ -10,7 +10,7 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgrouting";
-  version = "4.0.3";
+  version = "4.1.0";
 
   nativeBuildInputs = [
     cmake
@@ -22,7 +22,7 @@ postgresqlBuildExtension (finalAttrs: {
     owner = "pgRouting";
     repo = "pgrouting";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wuo1ijlK3+eXle+odahcX/olxSr6FalnhETGInE3QKI=";
+    hash = "sha256-5y/TzTaJKQm8uhsUh1iRRhi8/iDQRr+Rr8cc2mQPVjw=";
   };
 
   meta = {
