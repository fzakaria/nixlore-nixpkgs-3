From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] officecli: 1.0.164 -> 1.0.165
Date: Sat, 21 Nov 2026 12:32:15 +0000
Message-ID: <591265.patch.d687dc54fa0a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/d687dc54fa0a8748d9f57b986aca66f082f17c0e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123215.1luxZnx8Nz6vZbIAQ_u3dV3O_612GBtk1-78386TPi0@z>

---
 pkgs/by-name/of/officecli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/of/officecli/package.nix b/pkgs/by-name/of/officecli/package.nix
index d91df959fb81..5c48005f916c 100644
--- a/pkgs/by-name/of/officecli/package.nix
+++ b/pkgs/by-name/of/officecli/package.nix
@@ -8,7 +8,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "officecli";
-  version = "1.0.164";
+  version = "1.0.165";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildDotnetModule (finalAttrs: {
     owner = "iOfficeAI";
     repo = "OfficeCLI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yY2HA0A2AQfYAYUezGwSku0nmn6s7um674PiP6H4V04=";
+    hash = "sha256-uxf0lpKxbEJcWQyBofeIK5CkvdAQsWX/hfNAzyJvS1U=";
   };
 
   projectFile = "src/officecli/officecli.csproj";
