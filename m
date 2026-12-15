From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.mypy-boto3-frauddetector: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:05 +0000
Message-ID: <602713.patch.081574d19340@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/081574d19340604ddcde80dac047432d720c7dc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e32c95bb94c8..60a78af54c2d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -551,8 +551,8 @@ in
       "sha256-kC4z0WVPuw+nLZXdH6r7GvwYKPFltw8WAV358MZYwec=";
 
   mypy-boto3-frauddetector =
-    buildMypyBoto3Package "frauddetector" "1.44.0"
-      "sha256-V70JqgPlOtU+lsR89qwV9RIeUXDFTz+mGaF0ojGCrHQ=";
+    buildMypyBoto3Package "frauddetector" "1.45.0"
+      "sha256-GhrHshRQ5wO/hW0P8r8cgYMPMXyU+7d16jHcILhllPU=";
 
   mypy-boto3-fsx =
     buildMypyBoto3Package "fsx" "1.44.10"
