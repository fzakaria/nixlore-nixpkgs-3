From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petl: 1.8.1 -> 1.8.2
Date: Sun, 20 Dec 2026 08:04:49 +0000
Message-ID: <604976.patch.ff0127411fed@nixpkgs.nixlore.dev>
In-Reply-To: <604976@nixpkgs.nixlore.dev>
References: <604976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604976/commits/ff0127411fed3f87061afd3e44983983022dcf39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index d3623df452bd..1b3e5fb04553 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petl";
-  version = "1.8.1";
+  version = "1.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petl-developers";
     repo = "petl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6FAK58HD727hBmxZ3B8H/KqZwLYrw8O5UEkW/oNfo2g=";
+    hash = "sha256-7XGI/X6FltCKIbhPmISJCGYeaxA3Y69xtd5KPDFGMwk=";
   };
 
   build-system = [
