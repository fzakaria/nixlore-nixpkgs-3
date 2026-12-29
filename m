From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.mongodb: 2.5.10 -> 2.6.0
Date: Tue, 29 Dec 2026 05:39:28 +0000
Message-ID: <608812.patch.308537785f55@nixpkgs.nixlore.dev>
In-Reply-To: <608812@nixpkgs.nixlore.dev>
References: <608812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608812/commits/308537785f5570bc2de41710fa777fc9ab8b04c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/mongodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
index e02e46fe6476..7ceb4971b5b6 100644
--- a/pkgs/development/php-packages/mongodb/default.nix
+++ b/pkgs/development/php-packages/mongodb/default.nix
@@ -15,13 +15,13 @@
 
 buildPecl (finalAttrs: {
   pname = "mongodb";
-  version = "2.5.10";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-php-driver";
     tag = finalAttrs.version;
-    hash = "sha256-zFvoJuPhkxOHsecXjNKWg53uNgRMtZDCbRMCBC/l28Q=";
+    hash = "sha256-GK9+wUjJNUkbJwiCeRa7PYFqTVDOn7ha4wBMT/nD22o=";
     fetchSubmodules = true;
   };
 
