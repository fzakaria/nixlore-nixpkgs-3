From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] interactive-html-bom: fix build (pythonMetadataCheckPhase)
Date: Sun, 27 Dec 2026 11:50:24 +0000
Message-ID: <608016.patch.42798380a84a@nixpkgs.nixlore.dev>
In-Reply-To: <608016@nixpkgs.nixlore.dev>
References: <608016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608016/commits/42798380a84aff7fe8b5327c08ec7e1fdae13d70
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
index 76da9bbc2ea1..5284160a524c 100644
--- a/pkgs/by-name/in/interactive-html-bom/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom/package.nix
@@ -7,7 +7,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "interactive-html-bom";
+  pname = "InteractiveHtmlBom";
   version = "2.13.0";
   pyproject = true;
 
