From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rasm: 3.3.5 -> 3.3.6
Date: Wed, 23 Dec 2026 20:28:01 +0000
Message-ID: <606620.patch.ef0e40ccef5a@nixpkgs.nixlore.dev>
In-Reply-To: <606620@nixpkgs.nixlore.dev>
References: <606620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606620/commits/ef0e40ccef5afc0b5d1952dd6a6b86b675e95cc7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index 92ed72149d2c..660ac50dcb42 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasm";
-  version = "3.3.5";
+  version = "3.3.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "EdouardBERGE";
     repo = "rasm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vYbd9mzEeAr18nUc2GDfrq7VUJ1BRYZ/pcFQmBgYzmE=";
+    hash = "sha256-qDGWAzOox51SHLRvSxEUeYtu2pWwAhTCAbwvQlDPQtA=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
