From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] pythonPackages.ansible2: fix name
Date: Sat, 23 Apr 2016 14:51:29 +0000
Message-ID: <14927.patch.55afa5f70166@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/55afa5f70166163ab99fe03a614beade675eddc6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7c52eb85353..d2658e1b969e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -707,8 +707,8 @@ in modules // {
   };
 
   ansible2 = buildPythonPackage rec {
-    version    = "v2.0.0.2";
-    name       = "ansible-${version}";
+    version    = "2.0.0.2";
+    name       = "ansible";
 
     src = pkgs.fetchurl {
       url    = "http://releases.ansible.com/ansible/ansible-2.0.0.2.tar.gz";
