From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plover_5: 5.4.0 -> 5.4.3
Date: Thu, 27 Aug 2026 08:31:44 +0000
Message-ID: <556961.patch.4d2e333a7e68@nixpkgs.nixlore.dev>
In-Reply-To: <556961@nixpkgs.nixlore.dev>
References: <556961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556961/commits/4d2e333a7e68203f98de170619f39cc21e9d127b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plover/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index 695b239a43cd..5a4bc66db3be 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -54,14 +54,14 @@ in
 buildPythonPackage (finalAttrs: {
 
   pname = "plover";
-  version = "5.4.0";
+  version = "5.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opensteno";
     repo = "plover";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qaEuzPVqh+e3qq778VdUaRufGzOx9HyUnygIbA0+6kw=";
+    hash = "sha256-4zufYAd7TcQo/gUMmyijhR+jEkE8OZa/5qClr4BTp4o=";
   };
 
   postPatch = ''
