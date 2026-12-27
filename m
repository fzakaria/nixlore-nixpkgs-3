From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matter-python-client: 1.6.1 -> 1.6.2
Date: Sun, 27 Dec 2026 16:22:55 +0000
Message-ID: <608123.patch.1dd5c603d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <608123@nixpkgs.nixlore.dev>
References: <608123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608123/commits/1dd5c603d7ed692bfa33815e3de1aa861c2910cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matter-python-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matter-python-client/default.nix b/pkgs/development/python-modules/matter-python-client/default.nix
index 4ecf600dd321..ae31b4da5d44 100644
--- a/pkgs/development/python-modules/matter-python-client/default.nix
+++ b/pkgs/development/python-modules/matter-python-client/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "matter-python-client";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PUXWxsPzHoJryixXTUIHvKLjqZGc4lvRGyZl8c/TT5I=";
+    hash = "sha256-dghqiF6BiQvSphfTg2vU4MXzVJqcIzHlbZ7pg6H3MRY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python_client";
