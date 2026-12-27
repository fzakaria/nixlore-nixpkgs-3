From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hiyapyco: 0.7.0 -> 0.7.1
Date: Sun, 27 Dec 2026 19:23:38 +0000
Message-ID: <608177.patch.1f1edc65c55b@nixpkgs.nixlore.dev>
In-Reply-To: <608177@nixpkgs.nixlore.dev>
References: <608177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608177/commits/1f1edc65c55b0a724e74d2ef042812454eea05e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hiyapyco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hiyapyco/default.nix b/pkgs/development/python-modules/hiyapyco/default.nix
index b47c5a3cc006..56f6907dbbde 100644
--- a/pkgs/development/python-modules/hiyapyco/default.nix
+++ b/pkgs/development/python-modules/hiyapyco/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hiyapyco";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zerwes";
     repo = "hiyapyco";
     tag = "release-${version}";
-    hash = "sha256-uF5DblAg4q8L1tZKopcjJ14NIQVQF5flNHdZ/jnw71M=";
+    hash = "sha256-BVG16r9q6/EELCXMZ669RQ7mcaKznxvm4GZToIIkQ44=";
   };
 
   nativeBuildInputs = [ setuptools ];
