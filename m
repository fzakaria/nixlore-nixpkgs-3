From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] python3Packages.mypy-boto3-cleanrooms: 1.45.0 -> 1.45.2
Date: Fri, 18 Dec 2026 13:52:59 +0000
Message-ID: <604219.patch.36704c59a18f@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/36704c59a18ffef3eb814f1ffbbc09bcd4a47b65
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fd04afdf6084..697ca0cc9bf3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -207,8 +207,8 @@ in
       "sha256-2wuSDHuyww5BPGiZC1UGeOwkQpGyzeATRsznqOmvb0o=";
 
   mypy-boto3-cleanrooms =
-    buildMypyBoto3Package "cleanrooms" "1.45.0"
-      "sha256-bhJLopnNXyrv38gpnPj0TIEGaSBrxihNcN0zgRyDKg8=";
+    buildMypyBoto3Package "cleanrooms" "1.45.2"
+      "sha256-W7gAjY3AvMRTSIqHu7BINiJRiF7O1FUMeIQD9rRWd5g=";
 
   mypy-boto3-cloud9 =
     buildMypyBoto3Package "cloud9" "1.45.0"
