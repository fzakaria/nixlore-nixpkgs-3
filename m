From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webauthn: 3.0.0 -> 3.1.0
Date: Tue, 29 Sep 2026 08:20:09 +0000
Message-ID: <568176.patch.48ef5b3257d2@nixpkgs.nixlore.dev>
In-Reply-To: <568176@nixpkgs.nixlore.dev>
References: <568176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568176/commits/48ef5b3257d22f495ffbbb052cc6c94cb78b30c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webauthn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webauthn/default.nix b/pkgs/development/python-modules/webauthn/default.nix
index b270b017495a..b5bb07c8cfbd 100644
--- a/pkgs/development/python-modules/webauthn/default.nix
+++ b/pkgs/development/python-modules/webauthn/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "webauthn";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "duo-labs";
     repo = "py_webauthn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rT/B95ILb2cI/HH01IC5b4319zdKnrf4ZLUIpAeC3fM=";
+    hash = "sha256-rCfgXe2763nH6sn7NBshBCC+nOU5tAkTYMlbJZ2RPvY=";
   };
 
   build-system = [ setuptools ];
