From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/41] python3Packages.mypy-boto3-voice-id: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:24 +0000
Message-ID: <604219.patch.60255b45674c@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/60255b45674cf8baae25758c49e5e7185b7c79f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 49998405d6ed..07ddfb9cc6df 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1378,8 +1378,8 @@ in
       "sha256-l/QvDQL6pTxjXY/JgovLcAbH4haxCFOEPQJPM9+9Tr4=";
 
   mypy-boto3-voice-id =
-    buildMypyBoto3Package "voice-id" "1.44.0"
-      "sha256-Wru7Xj5yL74i6gcqXwpRbK1nPm1mN5UrH4Fe3yn7QzE=";
+    buildMypyBoto3Package "voice-id" "1.45.0"
+      "sha256-d+eDCSoTCEKnvNS5Mv/aW9p1zmm4oqWleiY8D0bL/ms=";
 
   mypy-boto3-vpc-lattice =
     buildMypyBoto3Package "vpc-lattice" "1.44.3"
