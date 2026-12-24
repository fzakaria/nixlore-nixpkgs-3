From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jello: 2.0.0 -> 2.1.0
Date: Thu, 24 Dec 2026 04:25:32 +0000
Message-ID: <606774.patch.1ebab2a879f9@nixpkgs.nixlore.dev>
In-Reply-To: <606774@nixpkgs.nixlore.dev>
References: <606774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606774/commits/1ebab2a879f9638f3d9397b16334f2473e310282
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224042532.t8ogEb45MSfSIV9LoyC7gl6fI_9vWH-c5lKM_iHrPZQ@z>

---
 pkgs/development/python-modules/jello/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jello/default.nix b/pkgs/development/python-modules/jello/default.nix
index 94be2fe90c27..ba5e06467204 100644
--- a/pkgs/development/python-modules/jello/default.nix
+++ b/pkgs/development/python-modules/jello/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jello";
-  version = "2.0.0";
+  version = "2.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jello";
     tag = "v${version}";
-    hash = "sha256-ew2+wAM5e0bvaxK5YbfrOAdXuYHRDDwx+mRufkQhpFw=";
+    hash = "sha256-8W6oixI3IEx86Iw/HtRoDzDRokCn9vrcsoUIgqLo/xc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
