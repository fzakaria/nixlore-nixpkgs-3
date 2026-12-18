From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vacuum-map-parser-ijai: 0.1.1 -> 0.1.2
Date: Fri, 18 Dec 2026 21:02:04 +0000
Message-ID: <604401.patch.7d249b1fbe8d@nixpkgs.nixlore.dev>
In-Reply-To: <604401@nixpkgs.nixlore.dev>
References: <604401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604401/commits/7d249b1fbe8d7561b61db0c3d940e1b225a1b3c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vacuum-map-parser-ijai/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
index ee5496653126..8a9ccdafe1ac 100644
--- a/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
+++ b/pkgs/development/python-modules/vacuum-map-parser-ijai/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vacuum-map-parser-ijai";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maksp86";
     repo = "Python-package-vacuum-map-parser-ijai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SF5v4QlOHV4JSZgawW6XW08wQWXPCeP1oXwlKrHhkKs=";
+    hash = "sha256-RUC1RFQqqFD3K4njepnZ//8ULwxz/eOT/2h3SAIvoYo=";
   };
 
   build-system = [ poetry-core ];
