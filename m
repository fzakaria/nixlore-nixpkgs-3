From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vcard:_1.0.0_=E2=86=92_1.0.1?=
Date: Sun, 27 Dec 2026 23:40:54 +0000
Message-ID: <608272.patch.8d4dfb44fe9d@nixpkgs.nixlore.dev>
In-Reply-To: <608272@nixpkgs.nixlore.dev>
References: <608272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608272/commits/8d4dfb44fe9d2476bf1a08ea0332b95d0c7cf792
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
index 88ac1992cd90..7afb39895d1e 100644
--- a/pkgs/development/python-modules/vcard/default.nix
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "vcard";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "engmark";
     repo = "vcard";
     tag = "v${version}";
-    hash = "sha256-c6lj4sCXlQd5Bh5RLuZUIaTirVHtkRfYUAUtZI+1MeI=";
+    hash = "sha256-qTtbS+ZvQIwQyIrPzFS5BEjmFM/wj3h9zuhclFGfFnQ=";
   };
 
   build-system = [ setuptools ];
