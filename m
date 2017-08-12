From: "Ben Darwin" <ben@ramanujan>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.paramz: fix URL
Date: Sat, 12 Aug 2017 03:02:57 +0000
Message-ID: <28176.patch.aa7627310cef@nixpkgs.nixlore.dev>
In-Reply-To: <28176@nixpkgs.nixlore.dev>
References: <28176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28176/commits/aa7627310cef0c4201d45f9dc22a34effa23c0b3
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paramz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paramz/default.nix b/pkgs/development/python-modules/paramz/default.nix
index 97d4d6de4041..5137485a58fd 100644
--- a/pkgs/development/python-modules/paramz/default.nix
+++ b/pkgs/development/python-modules/paramz/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "Parameterization framework for parameterized model creation and handling";
-    homepage = https://github.com/sodz/paramz;
+    homepage = https://github.com/sods/paramz;
     license = licenses.bsd3;
     maintainers = with maintainers; [ bcdarwin ];
   };
