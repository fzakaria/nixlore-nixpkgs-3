From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yolink-api: 0.6.6 -> 0.7.2
Date: Thu, 17 Dec 2026 07:31:00 +0000
Message-ID: <603544.patch.b39456e42c60@nixpkgs.nixlore.dev>
In-Reply-To: <603544@nixpkgs.nixlore.dev>
References: <603544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603544/commits/b39456e42c607f8ef560f818c7d31c6135db8e7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YoSmart-Inc/yolink-api/compare/v0.6.6...v0.7.2

Changelog: https://github.com/YoSmart-Inc/yolink-api/releases/tag/v0.7.2
---
 pkgs/development/python-modules/yolink-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 59b8c78ca639..e9e7d6d820b5 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yolink-api";
-  version = "0.6.6";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "YoSmart-Inc";
     repo = "yolink-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M7PE1ykY6gJZ15toIfvREP636yLSz7Y2389wZJrTQZA=";
+    hash = "sha256-cjNNV/M5B7IvjF2mLWOO8JqcTJu2CTxrmJIkJAhDddY=";
   };
 
   build-system = [ setuptools ];
