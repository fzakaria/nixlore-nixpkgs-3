From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylacus: 1.28.1 -> 1.28.2
Date: Tue, 22 Dec 2026 08:06:04 +0000
Message-ID: <605903.patch.cf3922d2298a@nixpkgs.nixlore.dev>
In-Reply-To: <605903@nixpkgs.nixlore.dev>
References: <605903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605903/commits/cf3922d2298a32e3e6e4e60f8e7425aabb5e8804
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylacus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylacus/default.nix b/pkgs/development/python-modules/pylacus/default.nix
index 3fba3d5fc418..6f9238b2f146 100644
--- a/pkgs/development/python-modules/pylacus/default.nix
+++ b/pkgs/development/python-modules/pylacus/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylacus";
-  version = "1.28.1";
+  version = "1.28.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "PyLacus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DDb2n9hs6jrxi5wxO8eeFtwtjPbuRhsPZh720S2HSt8=";
+    hash = "sha256-fXOOuMSdMvH3CMMk1EIsSEThn3Fi8GbSe4SNkLtyfko=";
   };
 
   build-system = [ poetry-core ];
