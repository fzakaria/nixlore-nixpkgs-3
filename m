From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fixup! uritemplate: init at 0.6
Date: Fri, 27 May 2016 13:08:13 +0000
Message-ID: <15753.patch.02bdee8856dc@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753/commits/02bdee8856dc3f8d30e5cf0a58364d49a807b1f2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5af8340ac65..c695782838ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22762,7 +22762,7 @@ in modules // {
       sha256 = "1zapwg406vkwsirnzc6mwq9fac4az8brm6d9bp5xpgkyxc5263m3";
     };
 
-		buildInputs = with self; [ simplejson ];
+    buildInputs = with self; [ simplejson ];
 
     meta = with stdenv.lib; {
       homepage = https://github.com/uri-templates/uritemplate-py;
@@ -22770,7 +22770,7 @@ in modules // {
       license = licenses.asl20;
       maintainers = with maintainers; [ matthiasbeyer ];
     };
-	};
+  };
 
   traceback2 = buildPythonPackage rec {
     version = "1.4.0";
