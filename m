From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clockenstein: 2.0.8 -> 2.0.9
Date: Sun, 20 Dec 2026 09:06:03 +0000
Message-ID: <604993.patch.eb629b5fd8fb@nixpkgs.nixlore.dev>
In-Reply-To: <604993@nixpkgs.nixlore.dev>
References: <604993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604993/commits/eb629b5fd8fb61abf2e1baef06a57270074c4f2c
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xapp-project/clockenstein/compare/2.0.8...2.0.9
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
