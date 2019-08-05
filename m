From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python37Packages.asgiref: 3.2.0 -> 3.2.1
Date: Mon, 05 Aug 2019 07:26:00 +0000
Message-ID: <66026.patch.88f21d63a249@nixpkgs.nixlore.dev>
In-Reply-To: <66026@nixpkgs.nixlore.dev>
References: <66026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66026/commits/88f21d63a24948043cb2cfceee1f413bf7233cec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asgiref/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asgiref/default.nix b/pkgs/development/python-modules/asgiref/default.nix
index 0e779a284dfe..295bc750f822 100644
--- a/pkgs/development/python-modules/asgiref/default.nix
+++ b/pkgs/development/python-modules/asgiref/default.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPythonPackage, pythonOlder, fetchFromGitHub, async-timeout, pytest, pytest-asyncio }:
 buildPythonPackage rec {
-  version = "3.2.0";
+  version = "3.2.1";
   pname = "asgiref";
 
   disabled = pythonOlder "3.5";
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     owner = "django";
     repo = pname;
     rev = version;
-    sha256 = "1rzglzdf0v9gcmjmrb7h843z1kcmz1pbbn1h40h8a7b910gxvq82";
+    sha256 = "16wb137dvnjmbmshy4r9vgsfjc4g8d6l527aj9d5vszyk5x5fm7d";
   };
 
   propagatedBuildInputs = [ async-timeout ];
