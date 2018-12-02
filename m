From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dpt-rp1-py: add unstable infix to version
Date: Sun, 02 Dec 2018 13:54:30 +0000
Message-ID: <51391.patch.d21e281c9541@nixpkgs.nixlore.dev>
In-Reply-To: <51391@nixpkgs.nixlore.dev>
References: <51391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51391/commits/d21e281c954146171f1ede51cd38121a8fdc16ca
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dpt-rp1-py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/dpt-rp1-py/default.nix b/pkgs/tools/misc/dpt-rp1-py/default.nix
index 8e5b15e5ee5b..88359adc3185 100644
--- a/pkgs/tools/misc/dpt-rp1-py/default.nix
+++ b/pkgs/tools/misc/dpt-rp1-py/default.nix
@@ -1,7 +1,7 @@
 { lib, python3Packages, fetchFromGitHub }:
 python3Packages.buildPythonApplication rec {
   pname = "dpt-rp1-py";
-  version = "2018-10-16";
+  version = "unstable-2018-10-16";
 
   src = fetchFromGitHub {
     owner = "janten";
