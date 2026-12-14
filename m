From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgroonga: 4.1.0 -> 4.1.1
Date: Mon, 14 Dec 2026 17:44:16 +0000
Message-ID: <602408.patch.ab6585dd642f@nixpkgs.nixlore.dev>
In-Reply-To: <602408@nixpkgs.nixlore.dev>
References: <602408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602408/commits/ab6585dd642f814cebfe90970b1361b000900f91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 955f7c92ccd6..88c1a1c32356 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -15,13 +15,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgroonga";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "pgroonga";
     repo = "pgroonga";
     tag = finalAttrs.version;
-    hash = "sha256-xoEFp4mj45f8K4C6FtTR08FyXYNmsqykQHpuxnm0qMA=";
+    hash = "sha256-O/zCOTj2t19T5TpJNDE0TlSgu6H9PVkGUH3hECGPH8M=";
   };
 
   nativeBuildInputs = [
