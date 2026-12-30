From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixup! python3Packages.parsel: 1.11.0 -> 1.12.1
Date: Wed, 30 Dec 2026 08:09:19 +0000
Message-ID: <609331.patch.64e947fc4b24@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/64e947fc4b24757ca8332ffc9205263b4d494b81
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsel/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsel/default.nix b/pkgs/development/python-modules/parsel/default.nix
index df7559f2c6c9..3a0a8de30842 100644
--- a/pkgs/development/python-modules/parsel/default.nix
+++ b/pkgs/development/python-modules/parsel/default.nix
@@ -6,7 +6,6 @@
   hatchling,
   jmespath,
   lxml,
-  packaging,
   psutil,
   pytestCheckHook,
   sybil,
@@ -29,7 +28,6 @@ buildPythonPackage (finalAttrs: {
     cssselect
     jmespath
     lxml
-    packaging
     w3lib
   ];
 
