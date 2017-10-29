From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] pythonPackages.construct: 2.8.10 -> 2.8.16
Date: Sun, 29 Oct 2017 15:14:17 +0000
Message-ID: <30932.patch.454ad93a358a@nixpkgs.nixlore.dev>
In-Reply-To: <30932@nixpkgs.nixlore.dev>
References: <30932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30932/commits/454ad93a358a99e2c1c9dd7c45fd0568f93fad85
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/construct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index 1845d7ec94f7..9d8e61d1f450 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   name = "construct-${version}";
-  version = "2.8.10";
+  version = "2.8.16";
 
   src = fetchFromGitHub {
     owner = "construct";
     repo = "construct";
     rev = "v${version}";
-    sha256 = "1xfmmc5pihn3ql9f7blrciy06y2bwczqvkbcpvh96dmgqwc3wys3";
+    sha256 = "0lzz1dy419n254qccch7yx4nkpwd0fsyjhnsnaf6ysgwzqxxv63j";
   };
 
   propagatedBuildInputs = [ six ];
