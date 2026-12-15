From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.mypy-boto3-comprehend: 1.44.1 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:12 +0000
Message-ID: <602713.patch.8da45fa01047@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/8da45fa0104700e4441796901d95c5d93005528e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dbdc64377f93..2ac8fb310065 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -319,8 +319,8 @@ in
       "sha256-CGViv3bfAo51zeKuTbP5oGnFe3T2vjAazLtbDDzJ9IU=";
 
   mypy-boto3-comprehend =
-    buildMypyBoto3Package "comprehend" "1.44.1"
-      "sha256-jIhJ89H/aFCUZ6Y+mJnD7DSbGd+T7JMnFnSg/UpjExM=";
+    buildMypyBoto3Package "comprehend" "1.45.0"
+      "sha256-dwM5cdS+6Qpzlbd+i/CIhrN9Xw3wiq1Z+pd9hYV5a0U=";
 
   mypy-boto3-comprehendmedical =
     buildMypyBoto3Package "comprehendmedical" "1.44.0"
