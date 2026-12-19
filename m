From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.mypy-boto3-connectcases: 1.45.0 -> 1.45.3
Date: Sat, 19 Dec 2026 09:39:24 +0000
Message-ID: <604580.patch.70752d13527a@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/70752d13527a44459d39177c335053b8086ecaf3
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 63c76cb1d96a..743a86bbaa7e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -347,8 +347,8 @@ in
       "sha256-LZahg9N2A8WxqwAITxGeKaHAKazSMvtAVm7LM0Qi2Ng=";
 
   mypy-boto3-connectcases =
-    buildMypyBoto3Package "connectcases" "1.45.0"
-      "sha256-4QgTjAYpAHdDV58W1Sp0Om4Glbz94cs7SWavGiQMUjM=";
+    buildMypyBoto3Package "connectcases" "1.45.3"
+      "sha256-7vuefUECqQkEMs+WpPQKMw8eFdwOxQmPZStrNBAwb6A=";
 
   mypy-boto3-connectparticipant =
     buildMypyBoto3Package "connectparticipant" "1.45.0"
