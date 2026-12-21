From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lib50: 3.2.3 -> 3.2.4
Date: Mon, 21 Dec 2026 18:54:24 +0000
Message-ID: <605651.patch.269bfb5acfc1@nixpkgs.nixlore.dev>
In-Reply-To: <605651@nixpkgs.nixlore.dev>
References: <605651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605651/commits/269bfb5acfc135d1e54fa856ef55752564933582
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lib50/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lib50/default.nix b/pkgs/development/python-modules/lib50/default.nix
index aa0b195408ff..ce5f5d5a7cfa 100644
--- a/pkgs/development/python-modules/lib50/default.nix
+++ b/pkgs/development/python-modules/lib50/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "lib50";
-  version = "3.2.3";
+  version = "3.2.4";
   pyproject = true;
 
   # latest GitHub release is several years old. Pypi is up to date.
   src = fetchPypi {
     pname = "lib50";
     inherit version;
-    hash = "sha256-8qQVDb269uq0aGCy6bVwg/e43KxnzjPUozB3+fhPMlI=";
+    hash = "sha256-60ZpDqDhB3B+rmxhaZtrQi2tekthjRtrDJlsdpcRrwk=";
   };
 
   build-system = [ setuptools ];
