From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appdaemon: 4.5.16 -> 4.6.0
Date: Mon, 21 Dec 2026 08:04:43 +0000
Message-ID: <605378.patch.3d206e16fba2@nixpkgs.nixlore.dev>
In-Reply-To: <605378@nixpkgs.nixlore.dev>
References: <605378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605378/commits/3d206e16fba23eb9fbec6ed6d328f84fa0b4a478
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appdaemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appdaemon/package.nix b/pkgs/by-name/ap/appdaemon/package.nix
index 499bb9021883..ebebb18a78e8 100644
--- a/pkgs/by-name/ap/appdaemon/package.nix
+++ b/pkgs/by-name/ap/appdaemon/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "appdaemon";
-  version = "4.5.16";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppDaemon";
     repo = "appdaemon";
     tag = finalAttrs.version;
-    hash = "sha256-eXV2tY91HyfiPCmmB9x4RP5sbBqn+85g3ZhG4Cm3szA=";
+    hash = "sha256-kqKXSTbVH0/RFEgRjSsIApvNZtnMQZXXMdsL1oiw5FE=";
   };
 
   postPatch = ''
