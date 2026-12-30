From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.mypy-boto3-connect: 1.45.9 -> 1.45.10
Date: Wed, 30 Dec 2026 08:51:26 +0000
Message-ID: <609342.patch.579a7b848a25@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/579a7b848a2581c02f338124ab9ff89548f2f18f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bbbd9d3c21b6..21dd8121fec2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-eKsDX1i1XT+zLZwOAgFFTGUdiaKCRDHnvb4IlSRCs78=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.45.9"
-      "sha256-aqL94Lo9U5lv//OWwA5jD6m6lZa779OcsbmdI6FXOaM=";
+    buildMypyBoto3Package "connect" "1.45.10"
+      "sha256-ksQCK0lRTB/Wdg7bdkPaFwiBJomfQvAt14geVadAf9o=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.45.0"
