From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.mypy-boto3-connect-contact-lens: 1.44.21 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:17 +0000
Message-ID: <602713.patch.9a3d74556535@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/9a3d74556535f2f264e7d17aa1613540968bc6f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 27918d444348..4c833fd59e08 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -339,8 +339,8 @@ in
       "sha256-ONcI51hFBNgWomjuEG0goJV/sJJmc9oPqTBklRCODu0=";
 
   mypy-boto3-connect-contact-lens =
-    buildMypyBoto3Package "connect-contact-lens" "1.44.21"
-      "sha256-3OmxIR91oYGokdt0i82VJJOr/yH7txCfEDyCTghwoxA=";
+    buildMypyBoto3Package "connect-contact-lens" "1.45.0"
+      "sha256-FtqAS/irw97dmPum49saNJWL7upnEyBGF/PW/sXjUe8=";
 
   mypy-boto3-connectcampaigns =
     buildMypyBoto3Package "connectcampaigns" "1.44.0"
