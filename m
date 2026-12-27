From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-base: 1.2.1 -> 1.2.2
Date: Sun, 27 Dec 2026 04:29:55 +0000
Message-ID: <607908.patch.c38ce4dd0a9b@nixpkgs.nixlore.dev>
In-Reply-To: <607908@nixpkgs.nixlore.dev>
References: <607908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607908/commits/c38ce4dd0a9ba2805ee584248dfb72bb0a97002f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-base/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-base/default.nix b/pkgs/development/python-modules/scikit-base/default.nix
index 52304ebcbb09..1dcdd63dd3a2 100644
--- a/pkgs/development/python-modules/scikit-base/default.nix
+++ b/pkgs/development/python-modules/scikit-base/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-base";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sktime";
     repo = "skbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hA9CSsrCIN5wfudPsDy1P+dail4TPcmB2olzcBocZ88=";
+    hash = "sha256-gYG7iYP2fif6RkCXh2tbpMcIX1jrSTfoLe+Q6Yw2pGE=";
   };
 
   build-system = [ setuptools ];
