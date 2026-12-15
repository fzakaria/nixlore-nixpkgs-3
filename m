From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.mypy-boto3-connect: 1.44.22 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:16 +0000
Message-ID: <602713.patch.42bc30409d0d@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/42bc30409d0d5c589a4dced585846a269347bbae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6ef6ce496f3d..27918d444348 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-eKsDX1i1XT+zLZwOAgFFTGUdiaKCRDHnvb4IlSRCs78=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.44.22"
-      "sha256-n3VYa/is+FaAnoM64+q186jU3IaMo4zWwT/qRfZjOvQ=";
+    buildMypyBoto3Package "connect" "1.45.0"
+      "sha256-ONcI51hFBNgWomjuEG0goJV/sJJmc9oPqTBklRCODu0=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.44.21"
