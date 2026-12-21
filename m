From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cwltool: 3.3.20261106131234 -> 3.3.20261216133330
Date: Mon, 21 Dec 2026 12:09:41 +0000
Message-ID: <605483.patch.4340e088890c@nixpkgs.nixlore.dev>
In-Reply-To: <605483@nixpkgs.nixlore.dev>
References: <605483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605483/commits/4340e088890c1680302ec8da0662f3f93830dc62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwltool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index fec34b6b96a4..9921e45f0ab2 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cwltool";
-  version = "3.3.20261106131234";
+  version = "3.3.20261216133330";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwltool";
     tag = finalAttrs.version;
-    hash = "sha256-oN64oZjivhlRdJtt+MSnwL+2eo159WbXQZvXycdryjA=";
+    hash = "sha256-b5qf1Piwi1iULqMd4xyhdqeuOOJrSHCnas+Csm+lFDg=";
   };
 
   postPatch = ''
