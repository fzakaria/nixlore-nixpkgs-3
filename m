From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tqdm: 4.70.0.20261204 -> 4.70.0.20261217
Date: Wed, 23 Dec 2026 00:20:25 +0000
Message-ID: <606220.patch.783f1047038e@nixpkgs.nixlore.dev>
In-Reply-To: <606220@nixpkgs.nixlore.dev>
References: <606220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606220/commits/783f1047038e7dcd92eb02cfb86654aacbf68fc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tqdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tqdm/default.nix b/pkgs/development/python-modules/types-tqdm/default.nix
index 8000866088cf..3dc6cc115957 100644
--- a/pkgs/development/python-modules/types-tqdm/default.nix
+++ b/pkgs/development/python-modules/types-tqdm/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-tqdm";
-  version = "4.70.0.20261204";
+  version = "4.70.0.20261217";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tqdm";
     inherit (finalAttrs) version;
-    hash = "sha256-R6NhGTxb+gTBlj40MtPQph/phvQZRfeaUJ2gzglrS44=";
+    hash = "sha256-4OXXr+wzwGeTl6a7ZxmIOvZOtvOZFtHGj3rrB57PRy0=";
   };
 
   build-system = [ setuptools ];
