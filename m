From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mypy-boto3-omics: 1.45.0 -> 1.45.6
Date: Tue, 22 Dec 2026 16:43:01 +0000
Message-ID: <606026.patch.a1cdfb5109c7@nixpkgs.nixlore.dev>
In-Reply-To: <606026@nixpkgs.nixlore.dev>
References: <606026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606026/commits/a1cdfb5109c74894e6f9ae4ccb7a7c63f3ab3cb4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4133b1b74e66..5b7c9481d70b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -962,8 +962,8 @@ in
       "sha256-dnLcsqZNOJ3veadvH3B9WRZkLu4Q9ARlpBIov0YLP/c=";
 
   mypy-boto3-omics =
-    buildMypyBoto3Package "omics" "1.45.0"
-      "sha256-8UvXjdaliKxKTB3iSNHLFTB6gpe9QRwdHcpT3DtfGhE=";
+    buildMypyBoto3Package "omics" "1.45.6"
+      "sha256-Na5sWe7hZR+PRw0RbbuBNAp7ejfL1I+hRyMUuS2PgeA=";
 
   mypy-boto3-opensearch =
     buildMypyBoto3Package "opensearch" "1.45.0"
