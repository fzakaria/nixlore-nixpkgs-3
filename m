From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interactive-html-bom: 2.12.0 -> 2.13.0
Date: Tue, 22 Dec 2026 16:05:05 +0000
Message-ID: <606016.patch.19ec39af61c0@nixpkgs.nixlore.dev>
In-Reply-To: <606016@nixpkgs.nixlore.dev>
References: <606016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606016/commits/19ec39af61c040237a22affb30be128576a14f6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index 22621bbdf098..76da9bbc2ea1 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "interactive-html-bom";
-  version = "2.12.0";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openscopeproject";
     repo = "InteractiveHtmlBom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zbT622rDKS4gZ6N+xJEFqoMJdRMi7RBaiMOVAGCTaKQ=";
+    hash = "sha256-Hl8k5QgOVenVVYZkwTSNgji+gZLXapXTf78VKYN0OpI=";
   };
 
   build-system = [ python3Packages.hatchling ];
