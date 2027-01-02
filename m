From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simplepush: 3.9.0 -> 3.9.1
Date: Sat, 02 Jan 2027 10:50:23 +0000
Message-ID: <610509.patch.9b4a10cce6c7@nixpkgs.nixlore.dev>
In-Reply-To: <610509@nixpkgs.nixlore.dev>
References: <610509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610509/commits/9b4a10cce6c7455e5278bce74b8c6db964e4d857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplepush/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplepush/default.nix b/pkgs/development/python-modules/simplepush/default.nix
index 63b3f0bd730d..ed99b203ba08 100644
--- a/pkgs/development/python-modules/simplepush/default.nix
+++ b/pkgs/development/python-modules/simplepush/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simplepush";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simplepush";
     repo = "simplepush-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xRYFvbrfhsd0qOLAH79sXKBVDdWxTq+cNGQni4783HA=";
+    hash = "sha256-C7cOL4VPfMCfPfbKgqrGKo2mAZzLT+nB55i77J4k1LI=";
   };
 
   build-system = [ hatchling ];
