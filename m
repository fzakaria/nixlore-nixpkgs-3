From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.mypy-boto3-codeguru-reviewer: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:03 +0000
Message-ID: <602713.patch.3904b5348891@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/3904b5348891cccab2ec960cbdf226446c3cf639
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b7887601cca9..26bc8513f837 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -279,8 +279,8 @@ in
       "sha256-sNHz03wnFSZUCpaLzwoP/uL123rEWNPizJnm4Iy3Fwk=";
 
   mypy-boto3-codeguru-reviewer =
-    buildMypyBoto3Package "codeguru-reviewer" "1.44.0"
-      "sha256-z3nETGSfwCS1QfzcQ2UHGSgW44rID2/Vvz1PPQpwYIo=";
+    buildMypyBoto3Package "codeguru-reviewer" "1.45.0"
+      "sha256-wbof9qpyQfC5Zbk75P8igpuMpld+yURYEG+qcXfSJR4=";
 
   mypy-boto3-codeguru-security =
     buildMypyBoto3Package "codeguru-security" "1.44.0"
