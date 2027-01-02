From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-nest-sdm: 9.2.3 -> 9.2.4
Date: Sat, 02 Jan 2027 06:17:47 +0000
Message-ID: <610450.patch.62b771b137e5@nixpkgs.nixlore.dev>
In-Reply-To: <610450@nixpkgs.nixlore.dev>
References: <610450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610450/commits/62b771b137e5f6230dd21e69f8ed89fa45cc36b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-nest-sdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-nest-sdm/default.nix b/pkgs/development/python-modules/google-nest-sdm/default.nix
index f1943cb1bbb1..88df25924109 100644
--- a/pkgs/development/python-modules/google-nest-sdm/default.nix
+++ b/pkgs/development/python-modules/google-nest-sdm/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-nest-sdm";
-  version = "9.2.3";
+  version = "9.2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "python-google-nest-sdm";
     tag = finalAttrs.version;
-    hash = "sha256-AQ8E2HS/QWI8kp1paXlwX96uYKiswcRpujqendekd1w=";
+    hash = "sha256-AXSZmjDULIkx3lhZ5/VTi3MQFxczc5FhDEuBB3F3utY=";
   };
 
   build-system = [ setuptools ];
