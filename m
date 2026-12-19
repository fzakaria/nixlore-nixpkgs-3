From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.mypy-boto3-vpc-lattice: 1.44.3 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:45 +0000
Message-ID: <604580.patch.16896e85ab7c@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/16896e85ab7cca0bc9c006578c419a53eb00077b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 07ddfb9cc6df..676091225b4b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1382,8 +1382,8 @@ in
       "sha256-d+eDCSoTCEKnvNS5Mv/aW9p1zmm4oqWleiY8D0bL/ms=";
 
   mypy-boto3-vpc-lattice =
-    buildMypyBoto3Package "vpc-lattice" "1.44.3"
-      "sha256-UxgRjfBNini7DRqdn5lRojy6AqtJ2vLAnzcfd+QmL9c=";
+    buildMypyBoto3Package "vpc-lattice" "1.45.0"
+      "sha256-dEUQ4BKhV5dF0ulA7QobRfBW7eNmr5qqn75ede5cn+Y=";
 
   mypy-boto3-waf =
     buildMypyBoto3Package "waf" "1.44.0"
