From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sievelib: 1.6.0 -> 1.7.0
Date: Tue, 22 Dec 2026 05:04:56 +0000
Message-ID: <605856.patch.e33c3beee20a@nixpkgs.nixlore.dev>
In-Reply-To: <605856@nixpkgs.nixlore.dev>
References: <605856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605856/commits/e33c3beee20a351001d8d74c19086751aa96efb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sievelib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
index d2042a4b79de..0f29e6033f3c 100644
--- a/pkgs/development/python-modules/sievelib/default.nix
+++ b/pkgs/development/python-modules/sievelib/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "sievelib";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VcEa0/QEqsX/D07J4K41Th2AOu1yxEUkWY0l3qyGsLg=";
+    hash = "sha256-t+VenGHhWj8cQ+LkDPgNquKA8+tSCZdZ2feCJFbTuM0=";
   };
 
   build-system = [ setuptools-scm ];
