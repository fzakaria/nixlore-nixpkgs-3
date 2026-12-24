From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-utils: 4.2.0 -> 5.0.0
Date: Thu, 24 Dec 2026 07:29:57 +0000
Message-ID: <606805.patch.29c05ad9f2aa@nixpkgs.nixlore.dev>
In-Reply-To: <606805@nixpkgs.nixlore.dev>
References: <606805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606805/commits/29c05ad9f2aa5e08a1d4b8ed6e621eb22f1509a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-utils/default.nix b/pkgs/development/python-modules/python-utils/default.nix
index 18046a94ff17..7679b685f01a 100644
--- a/pkgs/development/python-modules/python-utils/default.nix
+++ b/pkgs/development/python-modules/python-utils/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-utils";
-  version = "4.2.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "WoLpH";
     repo = "python-utils";
     tag = "v${version}";
-    hash = "sha256-09srwxTzDJ12MB8qCyt9SXa9zB+nWRx+x9wWjEUIngE=";
+    hash = "sha256-fSbeFaCSQwAQaQbW0/LciqDxG23ZzyHqpOR4lxt2gWA=";
   };
 
   build-system = [ uv-build ];
