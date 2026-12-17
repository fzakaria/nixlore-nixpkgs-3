From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-admin: 1.0.4 -> 1.0.5
Date: Thu, 17 Dec 2026 05:45:38 +0000
Message-ID: <603515.patch.8fd721c2ce75@nixpkgs.nixlore.dev>
In-Reply-To: <603515@nixpkgs.nixlore.dev>
References: <603515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603515/commits/8fd721c2ce75fd44f1e681deb20d9c95f4e29f43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette-admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index 0ad5db5c3d8a..9f7c1e334172 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "starlette-admin";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "starlette-admin";
     tag = version;
-    hash = "sha256-i5PT5bqm8W0L/88TnhW04nCrk7H/JoICt9HGvX6JN2c=";
+    hash = "sha256-zp+JIPTlzKBCN8e0mZ340AGR6Y0bePmPaA4N/VNitlA=";
   };
 
   build-system = [ hatchling ];
