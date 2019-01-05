From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] client-ip-echo: 0.1.0.3 -> 0.1.0.4
Date: Sat, 05 Jan 2019 22:43:54 +0000
Message-ID: <53467.patch.4d3867dd37e2@nixpkgs.nixlore.dev>
In-Reply-To: <53467@nixpkgs.nixlore.dev>
References: <53467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53467/commits/4d3867dd37e22840855bc137cedd71760ed0c70f
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/misc/client-ip-echo/client-ip-echo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/misc/client-ip-echo/client-ip-echo.nix b/pkgs/servers/misc/client-ip-echo/client-ip-echo.nix
index 1f5c6a20843a..ec1f82507ce1 100644
--- a/pkgs/servers/misc/client-ip-echo/client-ip-echo.nix
+++ b/pkgs/servers/misc/client-ip-echo/client-ip-echo.nix
@@ -1,12 +1,12 @@
 { mkDerivation, fetchFromGitHub, base, bytestring, network, stdenv }:
 mkDerivation {
   pname = "client-ip-echo";
-  version = "0.1.0.3";
+  version = "0.1.0.4";
   src = fetchFromGitHub {
     owner = "jerith666";
     repo = "client-ip-echo";
-    rev = "8d1a79d94a962b3266c1db51200913c2295d8922";
-    sha256 = "1g1s7i68n3906m3yjfygw96j64n8nh88lmf77blnz0xzrq4y3bgf";
+    rev = "58d1bc627c21008236afb1af4c09ba8153c95dad";
+    sha256 = "153fab87qq080a819bqbdan925045icqwxldwj3ps40w2ssn7a53";
   };
   isLibrary = false;
   isExecutable = true;
