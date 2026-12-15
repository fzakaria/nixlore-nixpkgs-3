From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.mypy-boto3-connectcases: 1.44.7 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:19 +0000
Message-ID: <602713.patch.a819a2d37c25@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a819a2d37c253db65942a6c2ada5a659d6e046b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 53718286ab04..59112c5e63af 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -347,8 +347,8 @@ in
       "sha256-LZahg9N2A8WxqwAITxGeKaHAKazSMvtAVm7LM0Qi2Ng=";
 
   mypy-boto3-connectcases =
-    buildMypyBoto3Package "connectcases" "1.44.7"
-      "sha256-Uphvp8M2PLJ68BVJa5O0so4usEi50hfKa+RSPfnqy3U=";
+    buildMypyBoto3Package "connectcases" "1.45.0"
+      "sha256-4QgTjAYpAHdDV58W1Sp0Om4Glbz94cs7SWavGiQMUjM=";
 
   mypy-boto3-connectparticipant =
     buildMypyBoto3Package "connectparticipant" "1.44.0"
