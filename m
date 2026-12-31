From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gekko: 1.3.3 -> 2.0.0
Date: Thu, 31 Dec 2026 18:40:57 +0000
Message-ID: <609919.patch.9fd8672da9d1@nixpkgs.nixlore.dev>
In-Reply-To: <609919@nixpkgs.nixlore.dev>
References: <609919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609919/commits/9fd8672da9d156a9cae33e9aa7b513c0207fc836
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gekko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gekko/default.nix b/pkgs/development/python-modules/gekko/default.nix
index dbb731184102..bbf3e7b5b42e 100644
--- a/pkgs/development/python-modules/gekko/default.nix
+++ b/pkgs/development/python-modules/gekko/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "gekko";
-  version = "1.3.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XX3Dgd/tRJssAewUZGA3roexL7LqFG2Cbi7iv4Snyk0=";
+    hash = "sha256-ckbbLRnOxQaWch2c4j7oObE7uXj1Ja5Sd9k2BLhls5s=";
   };
 
   build-system = [ setuptools ];
