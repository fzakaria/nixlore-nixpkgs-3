From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunk: 0.25.0 -> 0.26.0
Date: Tue, 15 Dec 2026 03:57:52 +0000
Message-ID: <602628.patch.5688e6461f7d@nixpkgs.nixlore.dev>
In-Reply-To: <602628@nixpkgs.nixlore.dev>
References: <602628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602628/commits/5688e6461f7d97db5fd1cce0e13f06a8b93f94f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index 30fce4c874d0..e7a34185e155 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -12,13 +12,13 @@
 
 let
   pname = "hunk";
-  version = "0.25.0";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "modem-dev";
     repo = "hunk";
     tag = "v${version}";
-    hash = "sha256-aa1oxfN/310nNKnurTyKh5RsaFmgEOKf5n2DFm0vtKk=";
+    hash = "sha256-z0M+va2IluJVYh1qYGPmx77cKgJmp66gG45Bc0zdQvo=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -58,7 +58,7 @@ let
 
     dontFixup = true;
 
-    outputHash = "sha256-M8JKWWwMSUaGkGO6n4Piqo2mNXgzicqb4pC1IqQAf04=";
+    outputHash = "sha256-ExLYF4j0rP3T4TOYaHqBlvlKzdcoMK+jTsrGs8F/M94=";
     outputHashMode = "recursive";
   };
 in
