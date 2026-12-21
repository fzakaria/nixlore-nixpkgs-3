From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] libsecretspec-resolver: 0.21.1 -> 0.22.0
Date: Mon, 21 Dec 2026 21:34:03 +0000
Message-ID: <605724.patch.a2d3fb667b41@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/a2d3fb667b4115ad8bef0efa007b1c3e0f99c886
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsecretspec-resolver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsecretspec-resolver/package.nix b/pkgs/by-name/li/libsecretspec-resolver/package.nix
index 17526ed556c1..775d6ee0afbd 100644
--- a/pkgs/by-name/li/libsecretspec-resolver/package.nix
+++ b/pkgs/by-name/li/libsecretspec-resolver/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsecretspec-resolver";
-  version = "0.21.1";
+  version = "0.22.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cachix";
     repo = "secretspec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8OC1WS8VWTSwUJlT/qWx9CCPmO90G2OWJxEKZGUgXqM=";
+    hash = "sha256-87nFqYWoIu9G5gdzIkH/AsrF/cHDk6O4KG3UvFzduXw=";
   };
 
   cmakeDir = "../libsecretspec-resolver";
