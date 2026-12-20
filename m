From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superlight: 1.0.7 -> 1.0.11
Date: Sun, 20 Dec 2026 09:07:58 +0000
Message-ID: <604996.patch.004d6b5f386a@nixpkgs.nixlore.dev>
In-Reply-To: <604996@nixpkgs.nixlore.dev>
References: <604996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604996/commits/004d6b5f386ad271308912ac050ca12c69f4a46d
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xapp-project/superlight/compare/1.0.7...1.0.11
---
 pkgs/by-name/su/superlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superlight/package.nix b/pkgs/by-name/su/superlight/package.nix
index ce5c01698dfd..6357cb980828 100644
--- a/pkgs/by-name/su/superlight/package.nix
+++ b/pkgs/by-name/su/superlight/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlight";
-  version = "1.0.7";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "superlight";
     tag = finalAttrs.version;
-    hash = "sha256-fm2/nRj70laAWhpIgfXOTEhaNW+/0suj/Lbo3RwAZUs=";
+    hash = "sha256-sAXoST3oijcx2HK7zrKZW0MOKyfxWONfpVpQLwKBj/g=";
   };
 
   strictDeps = true;
