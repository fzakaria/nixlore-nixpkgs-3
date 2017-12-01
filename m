From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jo: 1.0 -> 1.1
Date: Fri, 01 Dec 2017 10:00:33 +0000
Message-ID: <32221.patch.6191299474a9@nixpkgs.nixlore.dev>
In-Reply-To: <32221@nixpkgs.nixlore.dev>
References: <32221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32221/commits/6191299474a95cd69e1c1dcaebbe1b0813bb62a4
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/jo/default.nix b/pkgs/development/tools/jo/default.nix
index 09b5edeeecdf..a730cde042e2 100644
--- a/pkgs/development/tools/jo/default.nix
+++ b/pkgs/development/tools/jo/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   name = "jo-${version}";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "jpmens";
     repo = "jo";
 
     rev = "v${version}";
-    sha256="0vyi0aaxsp6x3cvym7mlcfdsxjhj5h0b00mqc42mg8kc95cyp2c1";
+    sha256="1gn9fa37mfb85dfjznyfgciibf142kp0gisc2l2pnz0zrakbvvy3";
   };
 
   enableParallelBuilding = true;
