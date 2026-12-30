From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.parsel: 1.11.0 -> 1.12.1
Date: Wed, 30 Dec 2026 08:09:16 +0000
Message-ID: <609331.patch.ac80e5ae0d02@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/ac80e5ae0d02419106c14882230c6eb2ded06dae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230080916.aVAcfn8uAFsWaNJLo_CZ4dOB3bSNFY6OsjLHHx5Dys0@z>

Changelog: https://github.com/scrapy/parsel/blob/v1.12.1/NEWS
---
 pkgs/development/python-modules/parsel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsel/default.nix b/pkgs/development/python-modules/parsel/default.nix
index 4def7d66d7f2..df7559f2c6c9 100644
--- a/pkgs/development/python-modules/parsel/default.nix
+++ b/pkgs/development/python-modules/parsel/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "parsel";
-  version = "1.11.0";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-WSX+CH6xb8QEp+2R4x4sHiqbIw2ktk802BNYwNDifog=";
+    hash = "sha256-9SbfhG86keE/VJkVbqPnVRFINM0Sa2LNHXhO9VjzpxM=";
   };
 
   build-system = [ hatchling ];
