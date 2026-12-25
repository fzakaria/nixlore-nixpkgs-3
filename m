From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg: 3.3.8 -> 3.3.11
Date: Fri, 25 Dec 2026 13:10:39 +0000
Message-ID: <607210.patch.d738a71a7547@nixpkgs.nixlore.dev>
In-Reply-To: <607210@nixpkgs.nixlore.dev>
References: <607210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607210/commits/d738a71a7547a520cdbdda0b1e1ce79f20c7b80d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psycopg/psycopg/blob/3.3.11/docs/news.rst#current-release
---
 pkgs/development/python-modules/psycopg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 7cd12a16d225..a30a19e36a23 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -34,14 +34,14 @@
 
 let
   pname = "psycopg";
-  version = "3.3.8";
+  version = "3.3.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psycopg";
     repo = "psycopg";
     tag = version;
-    hash = "sha256-Y1qSWMNXkvJBOVhRtRXBwHe+Jzyx/NiO1nnUKR0Hygw=";
+    hash = "sha256-BoRlA7rj9/7wY2H8lCwQ7ATUBAWn3BHB/P1VCi4ohDw=";
   };
 
   patches = [
