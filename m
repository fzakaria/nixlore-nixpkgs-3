From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.volvocarsapi: 0.6.0 -> 0.7.0
Date: Tue, 22 Dec 2026 21:05:52 +0000
Message-ID: <606141.patch.45fed342d917@nixpkgs.nixlore.dev>
In-Reply-To: <606141@nixpkgs.nixlore.dev>
References: <606141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606141/commits/45fed342d9179169ebbfcaeac71af3ad87f1d37a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/volvocarsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index 29999b158788..68e5d89fc80a 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "volvocarsapi";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thomasddn";
     repo = "volvo-cars-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vAbsgyzvndLATIKLxtiVk5+Xgc8o94LK+5q5SPlGz6s=";
+    hash = "sha256-SUcqZPz7fEd1ejWw40OChuWihNWDXtSOX/uQzR08z+k=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
