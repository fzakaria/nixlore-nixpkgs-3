From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.losant-rest: 2.3.0 -> 2.3.1
Date: Thu, 17 Dec 2026 06:14:32 +0000
Message-ID: <603523.patch.d52e8835fa4e@nixpkgs.nixlore.dev>
In-Reply-To: <603523@nixpkgs.nixlore.dev>
References: <603523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603523/commits/d52e8835fa4e06fa5470d0c4aca9a7c770f45af6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/losant-rest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/losant-rest/default.nix b/pkgs/development/python-modules/losant-rest/default.nix
index 4a62e3e66e65..82fcdfd5a764 100644
--- a/pkgs/development/python-modules/losant-rest/default.nix
+++ b/pkgs/development/python-modules/losant-rest/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "losant-rest";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Losant";
     repo = "losant-rest-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7KSW9jZRhByAKQlDBx74Jd+nyN5KqEDu0DFoHeTp7nU=";
+    hash = "sha256-nWADEA9+AWBkhAI8O6PSKrmXcCcdCmpdXYsWg1DUHQs=";
   };
 
   build-system = [ setuptools ];
