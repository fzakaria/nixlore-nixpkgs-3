From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.mypy-boto3-connectparticipant: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:20 +0000
Message-ID: <602713.patch.ad0bd337b483@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/ad0bd337b483976e2a7c2789b99b349996d6ca05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 59112c5e63af..5fa9b0369965 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -351,8 +351,8 @@ in
       "sha256-4QgTjAYpAHdDV58W1Sp0Om4Glbz94cs7SWavGiQMUjM=";
 
   mypy-boto3-connectparticipant =
-    buildMypyBoto3Package "connectparticipant" "1.44.0"
-      "sha256-76rpNA87G945z/KOnKpQ99KWgKNS6sp53wIh4rn6DCA=";
+    buildMypyBoto3Package "connectparticipant" "1.45.0"
+      "sha256-AAEYp7ewEPV7ITuXfIcKcZ72V/5QNiCwZsfovAPQPho=";
 
   mypy-boto3-controltower =
     buildMypyBoto3Package "controltower" "1.44.5"
