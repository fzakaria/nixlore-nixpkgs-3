From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inscriptis: 2.7.1 -> 2.9.0
Date: Tue, 23 Jun 2026 17:30:19 +0000
Message-ID: <534675.patch.5ef0664050d3@nixpkgs.nixlore.dev>
In-Reply-To: <534675@nixpkgs.nixlore.dev>
References: <534675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534675/commits/5ef0664050d30baa9f78a152f28c672a8b0ac51c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inscriptis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inscriptis/default.nix b/pkgs/development/python-modules/inscriptis/default.nix
index 3fb1e747349c..75e5328956db 100644
--- a/pkgs/development/python-modules/inscriptis/default.nix
+++ b/pkgs/development/python-modules/inscriptis/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "inscriptis";
-  version = "2.7.1";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "weblyzard";
     repo = "inscriptis";
     tag = version;
-    hash = "sha256-hNNPY2/SroVQnf04SJ/2yYorBgQJk6d0X616+w41Y1c=";
+    hash = "sha256-kWLWIc8t/KxfWsUf8foIyr7G4tb2w5o9UZO4BzKcOYI=";
   };
 
   build-system = [ hatchling ];
