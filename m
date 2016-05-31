From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] postgresql91: 9.1.20 -> 9.1.21
Date: Tue, 31 May 2016 13:51:54 +0000
Message-ID: <15863.patch.8b5c71264883@nixpkgs.nixlore.dev>
In-Reply-To: <15863@nixpkgs.nixlore.dev>
References: <15863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15863/commits/8b5c71264883fa076d1ebfb9924f296b4c6dcf4f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index bd7b8fd3dea0..541d716234fa 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -74,9 +74,9 @@ let
 in {
 
   postgresql91 = common {
-    version = "9.1.20";
+    version = "9.1.21";
     psqlSchema = "9.1";
-    sha256 = "0dr9hz1a0ax30f6jvnv2rck0zzxgk9x7nh4n1xgshrf26i1nq7kd";
+    sha256 = "14xkvv7ph7yh399wppqpil9lgh1vw53nyg5ynk5a8j9idw3yjvnn";
   };
 
   postgresql92 = common {
