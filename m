From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.repoze-who: 3.2.0 -> 3.3.0
Date: Thu, 31 Dec 2026 00:36:32 +0000
Message-ID: <609643.patch.fbf76ff5cbfa@nixpkgs.nixlore.dev>
In-Reply-To: <609643@nixpkgs.nixlore.dev>
References: <609643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609643/commits/fbf76ff5cbfa7678d24bfb626556f01b74795dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/repoze-who/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/repoze-who/default.nix b/pkgs/development/python-modules/repoze-who/default.nix
index 52c281b6d22d..c10cc0898351 100644
--- a/pkgs/development/python-modules/repoze-who/default.nix
+++ b/pkgs/development/python-modules/repoze-who/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "repoze-who";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "repoze";
     repo = "repoze.who";
     tag = version;
-    hash = "sha256-/Z+jbytIL5zZhNJ3B7HC9lDkK8pDwXu+gjxHPdnm890=";
+    hash = "sha256-w1zTmqVs6mkaiVsgEU+v/n+ebWcIxAlXcXg2VvuO0NY=";
   };
 
   build-system = [ setuptools ];
