From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python3Packages.mypy-boto3-codeguruprofiler: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:05 +0000
Message-ID: <602713.patch.5a9592846ef9@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/5a9592846ef9a4a74697610e23305eebc96413ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 80bcf9ab24a4..ae5783214a9e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -287,8 +287,8 @@ in
       "sha256-w1IQz4XqljhkrmXdVB8suLju0GnN3ggTgw+IonS1r/Y=";
 
   mypy-boto3-codeguruprofiler =
-    buildMypyBoto3Package "codeguruprofiler" "1.44.0"
-      "sha256-Du84JaqpcEGPFMRrXZnsrtn4GJKyu4Ct4s4jiLYyXTI=";
+    buildMypyBoto3Package "codeguruprofiler" "1.45.0"
+      "sha256-8EVQyeOQNzj4i9jY6ZjWZfzLpv53tbO0U9VI6dQAnfI=";
 
   mypy-boto3-codepipeline =
     buildMypyBoto3Package "codepipeline" "1.44.1"
