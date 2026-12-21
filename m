From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anyqt: 0.2.2 -> 0.2.3
Date: Mon, 21 Dec 2026 07:32:30 +0000
Message-ID: <605368.patch.4df5ff465694@nixpkgs.nixlore.dev>
In-Reply-To: <605368@nixpkgs.nixlore.dev>
References: <605368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605368/commits/4df5ff465694c408dbe6f48cf566d7615acd401d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyqt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index b21305a4a1cb..0e0703b74556 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anyqt";
-  version = "0.2.2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ales-erjavec";
     repo = "anyqt";
     tag = finalAttrs.version;
-    hash = "sha256-Fi6Rkhs3Ddxgavfiln2JUeCVjIl8Iycd3ZXeg2jicL8=";
+    hash = "sha256-cRufZXy7mc3Yave8gCMhZnlcmNv1hpj0YOAgIcYJRJg=";
   };
 
   build-system = [ setuptools ];
