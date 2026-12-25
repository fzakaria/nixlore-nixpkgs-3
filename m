From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lhpapi: 1.0.14 -> 2.0.0
Date: Fri, 25 Dec 2026 08:03:29 +0000
Message-ID: <607143.patch.a4754ca858b3@nixpkgs.nixlore.dev>
In-Reply-To: <607143@nixpkgs.nixlore.dev>
References: <607143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607143/commits/a4754ca858b39a6d1a2465b4a530156e5493f1f3
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/stephan192/lhpapi/releases/tag/v2.0.0
---
 pkgs/development/python-modules/lhpapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
index eec2551e32df..bcbca85031f7 100644
--- a/pkgs/development/python-modules/lhpapi/default.nix
+++ b/pkgs/development/python-modules/lhpapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lhpapi";
-  version = "1.0.14";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "lhpapi";
     tag = "v${version}";
-    hash = "sha256-VNYTUnczB9oQncLoXtLSlLeu4tHtmum7XGVukG4zMcs=";
+    hash = "sha256-OwKRI+9FjzbiTjR96f9AQg9aMDd/Gs4e8Tg+yGV7CMc=";
   };
 
   dependencies = [
