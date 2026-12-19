From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.mypy-boto3-pinpoint-sms-voice-v2: 1.45.0 -> 1.45.1
Date: Sat, 19 Dec 2026 09:39:34 +0000
Message-ID: <604580.patch.f1b665add609@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/f1b665add609137fe5546a8965bfce889e4e3451
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0804a4f6346b..7ef65cac5a66 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1038,8 +1038,8 @@ in
       "sha256-JcLYnJcn1zRRiUJANl+IO9Xx8mFrxdPyVmr8jGPei40=";
 
   mypy-boto3-pinpoint-sms-voice-v2 =
-    buildMypyBoto3Package "pinpoint-sms-voice-v2" "1.45.0"
-      "sha256-qT70J/Hx/WfTqrK5mIXralPlswhyBFdPxDyawKhaFsE=";
+    buildMypyBoto3Package "pinpoint-sms-voice-v2" "1.45.1"
+      "sha256-Ry7XGwCJyDLQPasYNrCTJNHEQHgRkWQWEAwdts3HeGc=";
 
   mypy-boto3-pipes =
     buildMypyBoto3Package "pipes" "1.45.0"
