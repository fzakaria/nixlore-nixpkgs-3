From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] clockenstein: 2.0.8 -> 2.0.9
Date: Mon, 21 Dec 2026 21:34:36 +0000
Message-ID: <605724.patch.83358049358c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/83358049358cd1408266995583b8d7af3c2fccc1
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/clockenstein/compare/2.0.8...2.0.9
---
 pkgs/by-name/cl/clockenstein/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clockenstein/package.nix b/pkgs/by-name/cl/clockenstein/package.nix
index a4214c12739d..0314aba226d9 100644
--- a/pkgs/by-name/cl/clockenstein/package.nix
+++ b/pkgs/by-name/cl/clockenstein/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clockenstein";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "clockenstein";
     tag = finalAttrs.version;
-    hash = "sha256-9mW6LvmD+V9GVdSnOaKYVT3tu6Fq+/MOR992lEUR0WQ=";
+    hash = "sha256-3FE2sZQs1naT24udWVn+e3qQrcOp1JBmLd8TlKt5RhM=";
   };
 
   strictDeps = true;
