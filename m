From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.teslajsonpy: 3.15.0 -> 3.15.2
Date: Sun, 27 Dec 2026 04:56:34 +0000
Message-ID: <607919.patch.8a51ef7d50be@nixpkgs.nixlore.dev>
In-Reply-To: <607919@nixpkgs.nixlore.dev>
References: <607919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607919/commits/8a51ef7d50bef95f603e41c892c4793162087458
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/teslajsonpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/teslajsonpy/default.nix b/pkgs/development/python-modules/teslajsonpy/default.nix
index b877e45c7e40..45765b95bc8c 100644
--- a/pkgs/development/python-modules/teslajsonpy/default.nix
+++ b/pkgs/development/python-modules/teslajsonpy/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "teslajsonpy";
-  version = "3.15.0";
+  version = "3.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zabuldon";
     repo = "teslajsonpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hPb39qaFUZbUmUfyDvsIagu7WxKZaL138uDj1S6eWGw=";
+    hash = "sha256-fZeb8GaP6EkeIL/FVjYiOUeSLwPjwzDUf4u61Qtfxtc=";
   };
 
   build-system = [ poetry-core ];
