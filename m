From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-socketio: 5.7.2 -> 5.7.3
Date: Wed, 16 Dec 2026 05:21:02 +0000
Message-ID: <603063.patch.d5a319a96275@nixpkgs.nixlore.dev>
In-Reply-To: <603063@nixpkgs.nixlore.dev>
References: <603063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603063/commits/d5a319a9627572c27baed45088ead1b492ec449b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-socketio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-socketio/default.nix b/pkgs/development/python-modules/flask-socketio/default.nix
index a5469fa1502f..4e59d13e44ff 100644
--- a/pkgs/development/python-modules/flask-socketio/default.nix
+++ b/pkgs/development/python-modules/flask-socketio/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "flask-socketio";
-  version = "5.7.2";
+  version = "5.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "Flask-SocketIO";
     tag = "v${version}";
-    hash = "sha256-nw7FnuQHR7UX8EOI2UezpmXXvbJkj5zrbDcFo9hdIaU=";
+    hash = "sha256-E0KYOjiTiDh/JOumUCKQadMBy00eJlOSOTdor58wkS4=";
   };
 
   build-system = [ setuptools ];
