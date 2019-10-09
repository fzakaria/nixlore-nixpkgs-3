From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ! fixup
Date: Wed, 09 Oct 2019 19:08:52 +0000
Message-ID: <70877.patch.6938ab38b671@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877/commits/6938ab38b67154948fe1f8af6904d21a523af9a4
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvcf/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvcf/default.nix b/pkgs/development/python-modules/pyvcf/default.nix
index 6b68e6790c30..26d9d650d570 100644
--- a/pkgs/development/python-modules/pyvcf/default.nix
+++ b/pkgs/development/python-modules/pyvcf/default.nix
@@ -3,8 +3,8 @@
 , fetchFromGitHub
 , pytest
 }:
-buildPythonPackage rec {
 
+buildPythonPackage rec {
   pname = "PyVCF";
   version = "0.6.8";
 
@@ -29,5 +29,4 @@ buildPythonPackage rec {
       types specified in the meta-information lines
     '';
   };
-
 }
