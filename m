From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zc-buildout: 6.1.0 -> 6.1.1
Date: Fri, 01 Jan 2027 05:01:38 +0000
Message-ID: <610053.patch.a8527370113e@nixpkgs.nixlore.dev>
In-Reply-To: <610053@nixpkgs.nixlore.dev>
References: <610053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610053/commits/a8527370113e1c176c54e289c40ef8802ad95745
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zc-buildout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zc-buildout/default.nix b/pkgs/development/python-modules/zc-buildout/default.nix
index ad10cb9445a2..fb1852fa9e39 100644
--- a/pkgs/development/python-modules/zc-buildout/default.nix
+++ b/pkgs/development/python-modules/zc-buildout/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "zc-buildout";
-  version = "6.1.0";
+  version = "6.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "buildout";
     repo = "buildout";
     tag = version;
-    hash = "sha256-qZ+FNBQih6DBWH9gZehIVb/0VWsQlDhqD0LEijInEf4=";
+    hash = "sha256-933tN/EkN7l4xS4GzKGmt1cBSv0gCDKEoEHAKt8KBHo=";
   };
 
   build-system = [ setuptools ];
