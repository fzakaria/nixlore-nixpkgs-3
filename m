From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.mypy-boto3-verifiedpermissions: 1.44.0 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:43 +0000
Message-ID: <604580.patch.b4ce649b3818@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/b4ce649b381831607d1585ca4bd6309992c98747
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4aa2b3b62ca7..49998405d6ed 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1374,8 +1374,8 @@ in
       "sha256-u0NGpymw8CagSZ5/UIOnI4NoDPNdsQDRCBn9yBiidws=";
 
   mypy-boto3-verifiedpermissions =
-    buildMypyBoto3Package "verifiedpermissions" "1.44.0"
-      "sha256-yKshXFywurG0ju+fM8KLXilIxM9ATcJUTa/8Pujoc34=";
+    buildMypyBoto3Package "verifiedpermissions" "1.45.0"
+      "sha256-l/QvDQL6pTxjXY/JgovLcAbH4haxCFOEPQJPM9+9Tr4=";
 
   mypy-boto3-voice-id =
     buildMypyBoto3Package "voice-id" "1.44.0"
