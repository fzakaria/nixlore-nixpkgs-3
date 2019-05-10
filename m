From: "mkgvt" <mkgvt@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/python-modules/py-radix/default.nix
Date: Fri, 10 May 2019 20:59:01 +0000
Message-ID: <61251.patch.70d4f8bab786@nixpkgs.nixlore.dev>
In-Reply-To: <61251@nixpkgs.nixlore.dev>
References: <61251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61251/commits/70d4f8bab7864d961d149a498393f061504faf65
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/development/python-modules/py-radix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-radix/default.nix b/pkgs/development/python-modules/py-radix/default.nix
index e12962a90101..b06de3a27a7f 100644
--- a/pkgs/development/python-modules/py-radix/default.nix
+++ b/pkgs/development/python-modules/py-radix/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mjschultz";
     repo = "py-radix";
-    rev = version;
+    rev = "v${version}";
     sha256 = "01xyn9lg6laavnzczf5bck1l1c2718ihxx0hvdkclnnxjqhbrqis";
   };
 
