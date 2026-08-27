From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plover: 5.4.0 -> 5.4.3
Date: Thu, 27 Aug 2026 12:47:10 +0000
Message-ID: <557039.patch.e1872cc45f4b@nixpkgs.nixlore.dev>
In-Reply-To: <557039@nixpkgs.nixlore.dev>
References: <557039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557039/commits/e1872cc45f4b35dffb5bf56f1dd6e771eda41763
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
