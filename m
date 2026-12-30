From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.mypy-boto3-mediapackagev2: 1.45.0 -> 1.45.10
Date: Wed, 30 Dec 2026 08:51:27 +0000
Message-ID: <609342.patch.8358061b3326@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/8358061b3326cc9a2fc887fe15c0899ffc447894
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 21dd8121fec2..3df89f73852f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -874,8 +874,8 @@ in
       "sha256-IqxJuXjIrpKeEvRn+yhiOqMKDjwUZR2dpg3D8Bi3hmE=";
 
   mypy-boto3-mediapackagev2 =
-    buildMypyBoto3Package "mediapackagev2" "1.45.0"
-      "sha256-TehTtuCVamyOMqR5a4kohdHruAbc8KIGXpIJFd2lLfY=";
+    buildMypyBoto3Package "mediapackagev2" "1.45.10"
+      "sha256-WatjvGw4naRjuEzkn30+lsBdfoeFV4ara8DyhOvrW8M=";
 
   mypy-boto3-mediastore =
     buildMypyBoto3Package "mediastore" "1.45.0"
