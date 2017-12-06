From: "Maik Figura" <maik@maikfigura.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove redundant dependency doCheck
Date: Wed, 06 Dec 2017 20:24:18 +0000
Message-ID: <32392.patch.9a97af098370@nixpkgs.nixlore.dev>
In-Reply-To: <32392@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392/commits/9a97af098370a34b5b8901d431dda3af483685e3
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pluggy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index bc6ac9630aa4..1154d9601dcf 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, pytest, six, doCheck ? true }:
+{ stdenv, buildPythonPackage, fetchPypi, pytest, six }:
 buildPythonPackage rec {
   pname = "pluggy";
   version = "0.6.0";
