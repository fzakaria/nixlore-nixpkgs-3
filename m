From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kiosker-python-api: 1.2.9 -> 1.3.0
Date: Thu, 24 Dec 2026 04:38:21 +0000
Message-ID: <606775.patch.2f23a319c77c@nixpkgs.nixlore.dev>
In-Reply-To: <606775@nixpkgs.nixlore.dev>
References: <606775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606775/commits/2f23a319c77cefcf1fc57655d516f50407308318
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/kiosker-python-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kiosker-python-api/default.nix b/pkgs/development/python-modules/kiosker-python-api/default.nix
index 839edb3b9d2c..3388f3428ce8 100644
--- a/pkgs/development/python-modules/kiosker-python-api/default.nix
+++ b/pkgs/development/python-modules/kiosker-python-api/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kiosker-python-api";
-  version = "1.2.9";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Top-North";
     repo = "kiosker-python";
     tag = finalAttrs.version;
-    hash = "sha256-DGJ1lxi4pP4gyRWDpeUdyPGCKQmzpRaWw8bwHrFUKF0=";
+    hash = "sha256-WVvZM20xWXQ1SZQICNXI5n27EyRCe1lm97J1+Beps7E=";
   };
 
   build-system = [ hatchling ];
