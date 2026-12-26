From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.mypy-boto3-medialive: 1.45.0 -> 1.45.8
Date: Sat, 26 Dec 2026 10:41:49 +0000
Message-ID: <607595.patch.1b4761a5dc67@nixpkgs.nixlore.dev>
In-Reply-To: <607595@nixpkgs.nixlore.dev>
References: <607595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607595/commits/1b4761a5dc6714efcd7c6c25d26138806d9fb514
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index aae086a1cd1a..45e5522c7338 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -862,8 +862,8 @@ in
       "sha256-mYwsq6a/NkdyjpI3ZO5uvVTnceHpBJAbu8nZCbDjHiY=";
 
   mypy-boto3-medialive =
-    buildMypyBoto3Package "medialive" "1.45.0"
-      "sha256-g3VzCalqkm9cIkFPZ7p1iX78Z2kiCAeyQBEJfUgKYiQ=";
+    buildMypyBoto3Package "medialive" "1.45.8"
+      "sha256-TW22robMFeJqp3v2I+VEfOnW8DR+QDZiDuv/bFzFnhs=";
 
   mypy-boto3-mediapackage =
     buildMypyBoto3Package "mediapackage" "1.45.0"
