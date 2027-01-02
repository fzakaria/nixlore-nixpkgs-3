From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zeversolar: 0.5.0 -> 0.5.1
Date: Sat, 02 Jan 2027 00:35:54 +0000
Message-ID: <610373.patch.df54e45dc85e@nixpkgs.nixlore.dev>
In-Reply-To: <610373@nixpkgs.nixlore.dev>
References: <610373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610373/commits/df54e45dc85eee07dd51554f2c096c3657c54578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102003554.qndrZG0NH_TbbQf8sCdjqk6J-Y2UOQu3YUHM4aEtBYA@z>

---
 pkgs/development/python-modules/zeversolar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeversolar/default.nix b/pkgs/development/python-modules/zeversolar/default.nix
index a92dfcf4373f..b37f607a4524 100644
--- a/pkgs/development/python-modules/zeversolar/default.nix
+++ b/pkgs/development/python-modules/zeversolar/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zeversolar";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kvanzuijlen";
     repo = "zeversolar";
     tag = finalAttrs.version;
-    hash = "sha256-O3TlFrPyjmly7oZMhIlXtSxTt5dj26/k4ld7pqON6tE=";
+    hash = "sha256-6bJ/CeL922QPZihKFtmYYN3Bq4L2w7BG2BOjFxQcE4A=";
   };
 
   build-system = [ poetry-core ];
