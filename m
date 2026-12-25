From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hpapi: 1.0.14 -> 2.1.0
Date: Fri, 25 Dec 2026 08:03:29 +0000
Message-ID: <607143.patch.ac001e888608@nixpkgs.nixlore.dev>
In-Reply-To: <607143@nixpkgs.nixlore.dev>
References: <607143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607143/commits/ac001e888608cc308c9f1d51de8f2d30bb9c1d40
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/stephan192/lhpapi/releases/tag/v2.0.0
               https://github.com/stephan192/lhpapi/releases/tag/v2.1.0
---
 pkgs/development/python-modules/lhpapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
index eec2551e32df..b4f30b60a1ab 100644
--- a/pkgs/development/python-modules/lhpapi/default.nix
+++ b/pkgs/development/python-modules/lhpapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lhpapi";
-  version = "1.0.14";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "lhpapi";
     tag = "v${version}";
-    hash = "sha256-VNYTUnczB9oQncLoXtLSlLeu4tHtmum7XGVukG4zMcs=";
+    hash = "sha256-ijHPDvg4CUTdOoegMaxatYFHrPzpi4jkpAniOOtqWCI=";
   };
 
   dependencies = [
