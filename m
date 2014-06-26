From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/95] abiword: fix typo in description (Microsof -> Microsoft)
Date: Thu, 26 Jun 2014 01:45:40 +0000
Message-ID: <3085.patch.4aa97431e230@nixpkgs.nixlore.dev>
In-Reply-To: <3085@nixpkgs.nixlore.dev>
References: <3085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3085/commits/4aa97431e23095084108e4048def978994f010c6
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/abiword/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index 0e5a6afcdc5f..d8b010b80f2d 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation {
     ];
 
   meta = {
-    description = "Word processing program, similar to Microsof Word";
+    description = "Word processing program, similar to Microsoft Word";
   };
 }
