From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-socketio: 5.19.0 -> 5.20.0
Date: Wed, 16 Dec 2026 00:20:05 +0000
Message-ID: <603009.patch.140e5df99e42@nixpkgs.nixlore.dev>
In-Reply-To: <603009@nixpkgs.nixlore.dev>
References: <603009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603009/commits/140e5df99e4204a60fed212b62df9c9c539e38dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-socketio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
index 1480bcf93fb6..246d8e94ddee 100644
--- a/pkgs/development/python-modules/python-socketio/default.nix
+++ b/pkgs/development/python-modules/python-socketio/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "python-socketio";
-  version = "5.19.0";
+  version = "5.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "python-socketio";
     tag = "v${version}";
-    hash = "sha256-OBa+keXX1L5dvt0jxid1yw9P5tUA21ZLntZNroxXgkI=";
+    hash = "sha256-vnFlQE5YX73vTMF/s18wGJCxpwLPfsAniJY86jPadEY=";
   };
 
   build-system = [ setuptools ];
