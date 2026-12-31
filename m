From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meteoalarmapi: 0.12.0 -> 0.13.0
Date: Thu, 31 Dec 2026 01:20:29 +0000
Message-ID: <609667.patch.eb3fc476c50d@nixpkgs.nixlore.dev>
In-Reply-To: <609667@nixpkgs.nixlore.dev>
References: <609667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609667/commits/eb3fc476c50dac75a340039588070cc1dafa69de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meteoalarmapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meteoalarmapi/default.nix b/pkgs/development/python-modules/meteoalarmapi/default.nix
index de2c0e33cc35..34ddf3919c7e 100644
--- a/pkgs/development/python-modules/meteoalarmapi/default.nix
+++ b/pkgs/development/python-modules/meteoalarmapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "meteoalarmapi";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mastermc0";
     repo = "meteoalarmapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xXZnovMDX4YJGfi6XM9CEX5q/wZ8WHmwDr9+084SSY0=";
+    hash = "sha256-1zQ2flLXNO69E2m2C8AL+TtGnBY7HmtVymmxR73lM3g=";
   };
 
   build-system = [ hatchling ];
