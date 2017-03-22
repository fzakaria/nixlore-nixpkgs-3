From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/87] pythonPackages.podcastparser: correct license
Date: Wed, 22 Mar 2017 01:13:31 +0000
Message-ID: <24192.patch.13ede040f1a7@nixpkgs.nixlore.dev>
In-Reply-To: <24192@nixpkgs.nixlore.dev>
References: <24192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24192/commits/13ede040f1a7d552fd1d52ecdfa9b842f2d200d4
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/podcastparser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/podcastparser/default.nix b/pkgs/development/python-modules/podcastparser/default.nix
index ffdfa7a323ac..25682099225c 100644
--- a/pkgs/development/python-modules/podcastparser/default.nix
+++ b/pkgs/development/python-modules/podcastparser/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   meta = {
     description = "podcastparser is a simple, fast and efficient podcast parser written in Python.";
     homepage = http://gpodder.org/podcastparser/;
-    license = lib.licenses.gpl3;
+    license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ mic92 ];
   };
 }
