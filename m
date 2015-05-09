From: "Erik Timan" <dev@timan.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-packages: azure 0.10.0 -> 0.10.2
Date: Sat, 09 May 2015 19:38:44 +0000
Message-ID: <7782.patch.b884826d1553@nixpkgs.nixlore.dev>
In-Reply-To: <7782@nixpkgs.nixlore.dev>
References: <7782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7782/commits/b884826d15536ff4f0b39378276854d4572f4aaf
X-GitHub-Login: olcai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfc0c80f64ff..7020b17f273c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -732,12 +732,12 @@ let
   }));
 
   azure = buildPythonPackage rec {
-    version = "0.10.0";
+    version = "0.10.2";
     name = "azure-${version}";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/a/azure/${name}.zip";
-      md5 = "305b0036df5696d68369807835f554ae";
+      md5 = "8eaa0f8e649b21b6527a5ee801cef33a";
     };
 
     propagatedBuildInputs = with self; [ dateutil futures pyopenssl requests ];
