From: =?utf-8?q?Carlos_Jos=C3=A9_Ruiz-Henestrosa_Ruiz?= <ruizh.cj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fava: changed SHA256 hash and version
Date: Fri, 03 Nov 2017 23:06:54 +0000
Message-ID: <31212.patch.a2895b9084a8@nixpkgs.nixlore.dev>
In-Reply-To: <31212@nixpkgs.nixlore.dev>
References: <31212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31212/commits/a2895b9084a8531f072b05e59b7099202af07044
X-GitHub-Login: cruizh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/fava/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
index 7bc549dd0fc5..5fe20d80857a 100644
--- a/pkgs/applications/office/fava/default.nix
+++ b/pkgs/applications/office/fava/default.nix
@@ -1,14 +1,14 @@
 { stdenv, pkgs, fetchurl, python3Packages, fetchFromGitHub, fetchzip, python3, beancount }:
 
 python3Packages.buildPythonApplication rec {
-  version = "1.3";
+  version = "1.5";
   name = "fava-${version}";
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "fava";
     rev = "v${version}";
-    sha256 = "0g0aj0qcmpny6dipi00nks7h3mf5a4jfd6bxjm1rb5807wswcpg8";
+    sha256 = "03wgggc2lzma1d57l1l4z8q7dsqxlg90alg2p1734jhavskfqw63";
   };
 
   assets = fetchzip {
