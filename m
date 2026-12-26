From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsrip: 0.3.1 -> 0.4.0
Date: Sat, 26 Dec 2026 02:59:33 +0000
Message-ID: <607481.patch.72dbfb8de5a8@nixpkgs.nixlore.dev>
In-Reply-To: <607481@nixpkgs.nixlore.dev>
References: <607481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607481/commits/72dbfb8de5a846ffdf5697a0a8020141862babf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgsrip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
index d4df67e9ef74..8c2452a3e6f3 100644
--- a/pkgs/by-name/pg/pgsrip/package.nix
+++ b/pkgs/by-name/pg/pgsrip/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pgsrip";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "pgsrip";
     tag = finalAttrs.version;
-    hash = "sha256-gu+n1yzdZGT/LCXgSb1oioYaydG76iS40tiEJC15yIo=";
+    hash = "sha256-wBmVwf9vO12pOwREJkfGvYUVsS9jcyIGl/pc0N6JI0o=";
   };
 
   build-system = with python3Packages; [ hatchling ];
