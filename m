From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.electrolux-group-developer-sdk: 0.7.1 -> 0.7.2
Date: Fri, 18 Dec 2026 19:18:23 +0000
Message-ID: <604360.patch.d4d2ee4b7bdb@nixpkgs.nixlore.dev>
In-Reply-To: <604360@nixpkgs.nixlore.dev>
References: <604360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604360/commits/d4d2ee4b7bdbac7ea7810f18a03576b50c106bb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/electrolux-group-developer-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix b/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
index 2620c86d5df0..0412e9812371 100644
--- a/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
+++ b/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "electrolux-group-developer-sdk";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "electrolux-oss";
     repo = "electrolux-group-developer-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qZ/qdyKmsu3P5KOnB3dpzYhjux1DjUk/NyCVbP7Et/g=";
+    hash = "sha256-hwAwcX+9pHBNvqNySg7eGu2C12ius2zzqYbKtoSqIjc=";
   };
 
   build-system = [ poetry-core ];
