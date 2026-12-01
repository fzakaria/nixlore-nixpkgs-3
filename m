From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.limnoria: 2026.5.8 -> 2026.12.19
Date: Tue, 01 Dec 2026 00:05:10 +0000
Message-ID: <595870.patch.89cb005243ca@nixpkgs.nixlore.dev>
In-Reply-To: <595870@nixpkgs.nixlore.dev>
References: <595870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595870/commits/89cb005243ca8e9f24df4abdb84a6f40f5c8c83f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/progval/Limnoria/security/advisories/GHSA-p5r4-9hm8-f583

Fixes: GHSA-p5r4-9hm8-f583
---
 pkgs/development/python-modules/limnoria/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 6f476bed7fcd..ddfc22dfe8e0 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "limnoria";
-  version = "2026.5.8";
+  version = "2026.12.19";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-rJzXMC98+SNQlNnkdMK/YL7jln0UYL57rmzHQetUrvk=";
+    hash = "sha256-6YYi4XgN+fcRKfjly2HKSPkBieUE0Pggq7h8YzpoQbs=";
   };
 
   postPatch = ''
