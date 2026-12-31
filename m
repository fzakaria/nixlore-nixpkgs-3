From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/74] python3Packages.wikipedia-api: 0.16.0 -> 0.17.0
Date: Thu, 31 Dec 2026 03:59:59 +0000
Message-ID: <609704.patch.d82d24c2a17b@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/d82d24c2a17b21dbbb759889b6ae9ccc0c7470bd
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wikipedia-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wikipedia-api/default.nix b/pkgs/development/python-modules/wikipedia-api/default.nix
index 529a108ba776..8dd1c98b7b43 100644
--- a/pkgs/development/python-modules/wikipedia-api/default.nix
+++ b/pkgs/development/python-modules/wikipedia-api/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "wikipedia-api";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "martin-majlis";
     repo = "Wikipedia-API";
     tag = "v${version}";
-    hash = "sha256-UpRC/Itt//lFhXXtxAlzpqKwj54TZ8MSNm6pYnpyzzU=";
+    hash = "sha256-+XK4MEWSAPAdSSfyEjgJ0BqH8AGxLmIXIowcY/n9vZo=";
   };
 
   build-system = [ hatchling ];
