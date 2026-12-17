From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.koji: 1.36.1 -> 1.37.0
Date: Thu, 17 Dec 2026 02:07:06 +0000
Message-ID: <603481.patch.220c3f7c489e@nixpkgs.nixlore.dev>
In-Reply-To: <603481@nixpkgs.nixlore.dev>
References: <603481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603481/commits/220c3f7c489ec607014c0b9d5cf0b1cf8df50125
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/koji/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
index d0827e8e893f..72340f629756 100644
--- a/pkgs/development/python-modules/koji/default.nix
+++ b/pkgs/development/python-modules/koji/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "koji";
-  version = "1.36.1";
+  version = "1.37.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-j6KnXseGwQB83MLFWJVtxkY7axzI9oIBonsUUVZYZEQ=";
+    hash = "sha256-CbVJq8gI6GR7jI2rbdG9r7B4UgIYbZv2TubvjzpnkmE=";
   };
 
   build-system = [ setuptools ];
