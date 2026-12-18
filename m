From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] spicedb: 1.57.2 -> 1.58.0
Date: Fri, 18 Dec 2026 23:03:01 +0000
Message-ID: <604439.patch.20a61a6786e4@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/20a61a6786e4358a01b58d16918b193ec5dc688f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spicedb/package.nix b/pkgs/by-name/sp/spicedb/package.nix
index 9b6b653371bd..7be21497b137 100644
--- a/pkgs/by-name/sp/spicedb/package.nix
+++ b/pkgs/by-name/sp/spicedb/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "spicedb";
-  version = "1.57.2";
+  version = "1.58.0";
 
   src = fetchFromGitHub {
     owner = "authzed";
     repo = "spicedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gro752Xa1T8TMO45Oy4ZOSY+tmSr+Atrgbq6ESB2dvE=";
+    hash = "sha256-KdE34Ul9tayvtTniIbnYZlWcscDFgXudE9WZ/jneeog=";
   };
 
-  vendorHash = "sha256-Ok1qWn6yRPNsSbitr4I6AECYAgibGAdcTBxcw1F6MUo=";
+  vendorHash = "sha256-9oisP6YHU6uiaJStnJE0Lmq9ASxeFE7ymXMCr4IAS8o=";
 
   ldflags = [
     "-X 'github.com/jzelinskie/cobrautil/v2.Version=${finalAttrs.src.tag}'"
