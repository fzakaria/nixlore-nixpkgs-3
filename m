From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.mypy-boto3-iottwinmaker: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:33 +0000
Message-ID: <602713.patch.f4306a8d1aac@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/f4306a8d1aac37616e0fca24a31582c1e2b40829
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2050041cb4e7..1fb42748ff8f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -686,8 +686,8 @@ in
       "sha256-P7+Jb+HZjjXlUNG/l/NcYVLD6d3UjB2cqaxKA6aSajo=";
 
   mypy-boto3-iottwinmaker =
-    buildMypyBoto3Package "iottwinmaker" "1.44.0"
-      "sha256-7THMoXcSdmoCWLW1cVCBCi59k/la8NhsCTvCpaPDaPM=";
+    buildMypyBoto3Package "iottwinmaker" "1.45.0"
+      "sha256-ZMw5uJQRQDcBGJuclVd/XFE/dvGwh27NuAnHuSJX7CU=";
 
   mypy-boto3-iotwireless =
     buildMypyBoto3Package "iotwireless" "1.44.4"
