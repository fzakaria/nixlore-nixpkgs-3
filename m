From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.mypy-boto3-iot-jobs-data: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:27 +0000
Message-ID: <602713.patch.ffeef786cc1a@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/ffeef786cc1abaad04c13a122eb64b623db4a680
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 57434c8a1db7..4945314df990 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -638,8 +638,8 @@ in
       "sha256-ZlhkQNhGnygALe8jtEZ9pysEUAswfI5tQfOinwWMnP0=";
 
   mypy-boto3-iot-jobs-data =
-    buildMypyBoto3Package "iot-jobs-data" "1.44.0"
-      "sha256-vj5zonRPguSbUI3oVcdqM53CyePVNGpT4KHi1p1cBJ0=";
+    buildMypyBoto3Package "iot-jobs-data" "1.45.0"
+      "sha256-/Og2zZS0EI2qq72rXa6e16a9V0MjsBllZ/WR0UiDqnk=";
 
   mypy-boto3-iot1click-devices =
     buildMypyBoto3Package "iot1click-devices" "1.35.93"
