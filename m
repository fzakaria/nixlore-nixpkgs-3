From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lark-oapi: 1.9.0 -> 1.12.0
Date: Fri, 01 Jan 2027 16:41:12 +0000
Message-ID: <610219.patch.398427b480f2@nixpkgs.nixlore.dev>
In-Reply-To: <610219@nixpkgs.nixlore.dev>
References: <610219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610219/commits/398427b480f290f1c8aa670197df876341d37c7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lark-oapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
index 20f2f47ec78b..9d2d4bb059e5 100644
--- a/pkgs/development/python-modules/lark-oapi/default.nix
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lark-oapi";
-  version = "1.9.0";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "larksuite";
     repo = "oapi-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FX4ECfBS7DIABKxmDliC+0KHhcU3QI6rpklDWVEGX20=";
+    hash = "sha256-w4PD2HoE9+rswKnBNn17z+PQOuw7gRBG7p5QlLxMp1U=";
   };
 
   build-system = [ setuptools ];
