From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytenable: 26.10.1 -> 26.12.1
Date: Wed, 30 Dec 2026 03:11:38 +0000
Message-ID: <609253.patch.a6b76ebcbca4@nixpkgs.nixlore.dev>
In-Reply-To: <609253@nixpkgs.nixlore.dev>
References: <609253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609253/commits/a6b76ebcbca49bb6f5312afaf01d7354095ccee8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytenable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index 064c7a9ebb28..654fd06c3801 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytenable";
-  version = "26.10.1";
+  version = "26.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenable";
     repo = "pyTenable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tomPmKljJiZ1Zop4HOXS1zCYBApGlNI6U4rdk6L/Plg=";
+    hash = "sha256-OG5urhsu7XqjMARYoYXDmYLQNc4OMvAD+yTBlxXK210=";
   };
 
   build-system = [ setuptools ];
