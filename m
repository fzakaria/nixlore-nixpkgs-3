From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] colander: update license URL in comment
Date: Tue, 29 Dec 2026 04:37:59 +0000
Message-ID: <608802.patch.ee084638f102@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/ee084638f1022bf77ff3bf2d1ed4e9acd5278beb
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/python-modules/colander/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colander/default.nix b/pkgs/development/python-modules/colander/default.nix
index 652400b0ff12..72e3d6ac0b87 100644
--- a/pkgs/development/python-modules/colander/default.nix
+++ b/pkgs/development/python-modules/colander/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   meta = {
     description = "Simple schema-based serialization and deserialization library";
     homepage = "https://github.com/Pylons/colander";
-    license = lib.licenses.free; # http://repoze.org/LICENSE.txt
+    license = lib.licenses.free; # https://github.com/Pylons/colander/blob/main/LICENSE.txt
     maintainers = [ ];
   };
 }
