From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svglib: 2.2.0 -> 2.6.0
Date: Wed, 28 Oct 2026 03:50:05 +0000
Message-ID: <579917.patch.727d22aa6bb0@nixpkgs.nixlore.dev>
In-Reply-To: <579917@nixpkgs.nixlore.dev>
References: <579917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579917/commits/727d22aa6bb067f788832589284c99db1adf5fd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svglib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svglib/default.nix b/pkgs/development/python-modules/svglib/default.nix
index 0c48b426b9d2..cc4409607237 100644
--- a/pkgs/development/python-modules/svglib/default.nix
+++ b/pkgs/development/python-modules/svglib/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "svglib";
-  version = "2.2.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-veXF+bDgkfHiELiq/doHpJvY6/IcDpDWc4OmZcg1l6w=";
+    hash = "sha256-W4y1zN50sZ61h52v4m4ARqcb72RXH0ZlYYAJ/fN1eik=";
   };
 
   build-system = [ hatchling ];
