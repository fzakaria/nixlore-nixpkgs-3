From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.mypy-boto3-gamelift: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:07 +0000
Message-ID: <602713.patch.599aa7a2fac4@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/599aa7a2fac40f9066882e165d25982930b87494
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 36f651962602..1d22a22ef158 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -559,8 +559,8 @@ in
       "sha256-/wJF7u8KwwgBt48LHqGZdl/JdTqS0ZMRruRrnrpx+Ww=";
 
   mypy-boto3-gamelift =
-    buildMypyBoto3Package "gamelift" "1.44.0"
-      "sha256-NJZKouvHCPF5weMysc3MQJ4uiY8265p/oUZpT9PvEGE=";
+    buildMypyBoto3Package "gamelift" "1.45.0"
+      "sha256-Y60dGd6TWXjW+Ce4gDtqgI7lL1prVMp6ZxzcC6xZBX0=";
 
   mypy-boto3-glacier =
     buildMypyBoto3Package "glacier" "1.44.0"
