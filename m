From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-markdown: 3.11.4.20261217 -> 3.11.5.20261229
Date: Thu, 31 Dec 2026 01:01:52 +0000
Message-ID: <609660.patch.436dd6c9a3c4@nixpkgs.nixlore.dev>
In-Reply-To: <609660@nixpkgs.nixlore.dev>
References: <609660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609660/commits/436dd6c9a3c43cc9b83f161e7cc5f9ba8e26377a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-markdown/default.nix b/pkgs/development/python-modules/types-markdown/default.nix
index d3973fb03c7b..16e4dafc928b 100644
--- a/pkgs/development/python-modules/types-markdown/default.nix
+++ b/pkgs/development/python-modules/types-markdown/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-markdown";
-  version = "3.11.4.20261217";
+  version = "3.11.5.20261229";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_markdown";
     inherit (finalAttrs) version;
-    hash = "sha256-lJwN0zk/ZFMUp1ryq30Glha3fYun2yVA8GYYXwKSDAY=";
+    hash = "sha256-WuCi9QdDUhgBHP9h1soYFF7NY1vuiJDu9sLB7VLb38k=";
   };
 
   build-system = [ setuptools ];
