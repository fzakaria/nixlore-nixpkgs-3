From: "Maxim Krivchikov" <maxim.krivchikov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python27Packages.seaborn: remove FRidh from maintainers
Date: Sun, 23 Feb 2020 07:53:05 +0000
Message-ID: <80874.patch.b9b19a638987@nixpkgs.nixlore.dev>
In-Reply-To: <80874@nixpkgs.nixlore.dev>
References: <80874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80874/commits/b9b19a6389872e3dd40afd32752a0bf5e4920484
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6115b9235c49054638d7460dfe6eb7c2900f553)
---
 pkgs/development/python-modules/seaborn/0.9.1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/seaborn/0.9.1.nix b/pkgs/development/python-modules/seaborn/0.9.1.nix
index c87d2fac1f9a..552262bb514c 100644
--- a/pkgs/development/python-modules/seaborn/0.9.1.nix
+++ b/pkgs/development/python-modules/seaborn/0.9.1.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Statisitical data visualization";
     homepage = "http://stanford.edu/~mwaskom/software/seaborn/";
     license = with lib.licenses; [ bsd3 ];
-    maintainers = with lib.maintainers; [ fridh ];
+    maintainers = [ ];
   };
 }
