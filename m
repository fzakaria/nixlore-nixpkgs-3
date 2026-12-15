From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.mypy-boto3-fsx: 1.44.10 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:06 +0000
Message-ID: <602713.patch.8f7371ac2417@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/8f7371ac2417312b0a7ad9e86c59f57220fe95d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 60a78af54c2d..36f651962602 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -555,8 +555,8 @@ in
       "sha256-GhrHshRQ5wO/hW0P8r8cgYMPMXyU+7d16jHcILhllPU=";
 
   mypy-boto3-fsx =
-    buildMypyBoto3Package "fsx" "1.44.10"
-      "sha256-rYb9zHFExmkHJdjvltHqItz4EUw1buAQ5tiZ35vdYHU=";
+    buildMypyBoto3Package "fsx" "1.45.0"
+      "sha256-/wJF7u8KwwgBt48LHqGZdl/JdTqS0ZMRruRrnrpx+Ww=";
 
   mypy-boto3-gamelift =
     buildMypyBoto3Package "gamelift" "1.44.0"
