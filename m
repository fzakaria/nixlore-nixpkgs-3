From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.mypy-boto3-iotwireless: 1.44.4 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:34 +0000
Message-ID: <602713.patch.2cfb0c52c6b6@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/2cfb0c52c6b67df165c789b9e2f20ef378a2bbc7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1fb42748ff8f..22711b11ab75 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -690,8 +690,8 @@ in
       "sha256-ZMw5uJQRQDcBGJuclVd/XFE/dvGwh27NuAnHuSJX7CU=";
 
   mypy-boto3-iotwireless =
-    buildMypyBoto3Package "iotwireless" "1.44.4"
-      "sha256-7pLmZ8z7TcSqkHFRpYD1qFB4nICgLkls05Vk9R1RYyY=";
+    buildMypyBoto3Package "iotwireless" "1.45.0"
+      "sha256-AzmtKdTTCKN4TFDSQ1G+8rmHDkLcujFHHmrYWGVHf7c=";
 
   mypy-boto3-ivs =
     buildMypyBoto3Package "ivs" "1.44.0"
