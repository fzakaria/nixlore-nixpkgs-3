From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/41] python3Packages.mypy-boto3-payment-cryptography-data: 1.45.0 -> 1.45.2
Date: Fri, 18 Dec 2026 13:53:13 +0000
Message-ID: <604219.patch.85dfb3ab6d11@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/85dfb3ab6d11531947558db1e19dd78257861d19
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4471f31968fd..0804a4f6346b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1002,8 +1002,8 @@ in
       "sha256-iSPSn7NNVIFj8lB3PZq3iOcQAj9ty1BC7zoH38OTzbk=";
 
   mypy-boto3-payment-cryptography-data =
-    buildMypyBoto3Package "payment-cryptography-data" "1.45.0"
-      "sha256-Y8nXhAQvQs9T0IBkHIOTMNdGHqLB3M5nl8k0cO3vnNo=";
+    buildMypyBoto3Package "payment-cryptography-data" "1.45.2"
+      "sha256-rzWgBCx7i/TQLdNoAmoaqqrfntHTYzD+uFkKwtuhxvc=";
 
   mypy-boto3-pca-connector-ad =
     buildMypyBoto3Package "pca-connector-ad" "1.45.0"
