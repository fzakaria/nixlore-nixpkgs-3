From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwuzla: 0.10.0 -> 0.11.1
Date: Wed, 16 Dec 2026 18:42:41 +0000
Message-ID: <603338.patch.e39b7fa4112d@nixpkgs.nixlore.dev>
In-Reply-To: <603338@nixpkgs.nixlore.dev>
References: <603338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603338/commits/e39b7fa4112dad5130f58016459937a6ab32d4d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 6e3d64f88ac6..24ae1cd76860 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwuzla";
-  version = "0.10.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "bitwuzla";
     repo = "bitwuzla";
     tag = finalAttrs.version;
-    hash = "sha256-eRIvcRHNH88uopWRkgQS2hOYaCKWv1JbqCDMrbp8fOw=";
+    hash = "sha256-t4LlhXJFhEPrf1sCxZ2uFPyTbC71/Toz9MZwU0N0Hpk=";
   };
 
   strictDeps = true;
