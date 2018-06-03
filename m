From: "Notkea" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update python-dateutil 2.6.1 -> 2.7.3
Date: Sun, 03 Jun 2018 12:48:03 +0000
Message-ID: <41413.patch.6aa415c06b90@nixpkgs.nixlore.dev>
In-Reply-To: <41413@nixpkgs.nixlore.dev>
References: <41413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41413/commits/6aa415c06b9098f6d08dacd0822d7046bb2a66b1
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dateutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dateutil/default.nix b/pkgs/development/python-modules/dateutil/default.nix
index 32514f86226d..6a6723b23455 100644
--- a/pkgs/development/python-modules/dateutil/default.nix
+++ b/pkgs/development/python-modules/dateutil/default.nix
@@ -2,11 +2,11 @@
 buildPythonPackage rec {
   name = "${pname}-${version}";
   pname = "python-dateutil";
-  version = "2.6.1";
+  version = "2.7.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1jkahssf0ir5ssxc3ydbp8cpv77limn8d4s77szb2nrgl2r3h749";
+    sha256 = "e27001de32f627c22380a688bcc43ce83504a7bc5da472209b4c70f02829f0b8";
   };
 
   propagatedBuildInputs = [ six ];
