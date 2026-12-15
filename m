From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.mypy-boto3-comprehendmedical: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:13 +0000
Message-ID: <602713.patch.39531dabc593@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/39531dabc5937c1d48ce3583b524b2f5fe8430ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2ac8fb310065..72c93593c147 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -323,8 +323,8 @@ in
       "sha256-dwM5cdS+6Qpzlbd+i/CIhrN9Xw3wiq1Z+pd9hYV5a0U=";
 
   mypy-boto3-comprehendmedical =
-    buildMypyBoto3Package "comprehendmedical" "1.44.0"
-      "sha256-7fTiBDQhVg3bafWhrSUceL3wqKPyY9knBUBTLvHp3KU=";
+    buildMypyBoto3Package "comprehendmedical" "1.45.0"
+      "sha256-bItlMKM3K3k2TFVvbDcBDHZPyw+uxeAoqNjafTnp4M0=";
 
   mypy-boto3-compute-optimizer =
     buildMypyBoto3Package "compute-optimizer" "1.44.16"
