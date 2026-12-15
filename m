From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.mypy-boto3-iot-data: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:26 +0000
Message-ID: <602713.patch.76a815fad55c@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/76a815fad55cb52cc65081096a69bc54d72d6d93
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b1fb808df2f2..57434c8a1db7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -634,8 +634,8 @@ in
       "sha256-T7u7uAEKnmn9dvA0itxZrSQ5I9Uf5MfgpbAjFPHCYFM=";
 
   mypy-boto3-iot-data =
-    buildMypyBoto3Package "iot-data" "1.44.0"
-      "sha256-CcEjMJaou/oeTt7CyLb4FlwJP+qfpd1NLO1Vt/ahXvo=";
+    buildMypyBoto3Package "iot-data" "1.45.0"
+      "sha256-ZlhkQNhGnygALe8jtEZ9pysEUAswfI5tQfOinwWMnP0=";
 
   mypy-boto3-iot-jobs-data =
     buildMypyBoto3Package "iot-jobs-data" "1.44.0"
