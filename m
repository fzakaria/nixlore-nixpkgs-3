From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] officecli: 1.0.165 -> 1.0.169
Date: Sat, 02 Jan 2027 04:36:39 +0000
Message-ID: <610430.patch.df852f311de1@nixpkgs.nixlore.dev>
In-Reply-To: <610430@nixpkgs.nixlore.dev>
References: <610430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610430/commits/df852f311de1b7b0f4b07a8de8303eb153c96976
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/officecli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/officecli/package.nix b/pkgs/by-name/of/officecli/package.nix
index 5c48005f916c..9800d3735209 100644
--- a/pkgs/by-name/of/officecli/package.nix
+++ b/pkgs/by-name/of/officecli/package.nix
@@ -8,7 +8,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "officecli";
-  version = "1.0.165";
+  version = "1.0.169";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildDotnetModule (finalAttrs: {
     owner = "iOfficeAI";
     repo = "OfficeCLI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uxf0lpKxbEJcWQyBofeIK5CkvdAQsWX/hfNAzyJvS1U=";
+    hash = "sha256-3m3+hE5LlKPH2yCmfVllqyKXApLCsADjpbdSmAWWbms=";
   };
 
   projectFile = "src/officecli/officecli.csproj";
