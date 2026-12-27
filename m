From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rtb-data: 2.0.0 -> 2.0.1
Date: Sun, 27 Dec 2026 18:28:27 +0000
Message-ID: <608160.patch.6ad37879c222@nixpkgs.nixlore.dev>
In-Reply-To: <608160@nixpkgs.nixlore.dev>
References: <608160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608160/commits/6ad37879c222bfdb5384d8a9cf32d675f1854903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtb-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtb-data/default.nix b/pkgs/development/python-modules/rtb-data/default.nix
index 0edf959b0549..370ed0d19cb7 100644
--- a/pkgs/development/python-modules/rtb-data/default.nix
+++ b/pkgs/development/python-modules/rtb-data/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rtb-data";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "rtb_data";
     inherit (finalAttrs) version;
-    hash = "sha256-RNdaiszJjnAxIe1Hi13zYE9G0JyinipwQy0pO6zSd2w=";
+    hash = "sha256-DoVyWOoMaAeA80d3hL/qGi/Pmhpoz1vz29//S6uTkv0=";
   };
 
   build-system = [ hatchling ];
