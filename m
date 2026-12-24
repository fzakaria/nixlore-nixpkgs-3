From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oasdiff: 1.43.0 -> 1.46.0
Date: Thu, 24 Dec 2026 06:14:35 +0000
Message-ID: <606795.patch.7689001593b0@nixpkgs.nixlore.dev>
In-Reply-To: <606795@nixpkgs.nixlore.dev>
References: <606795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606795/commits/7689001593b0a11a256c15d9466546ab0d984207
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oasdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oasdiff/package.nix b/pkgs/by-name/oa/oasdiff/package.nix
index 36d94b11feab..0e42e51aa23c 100644
--- a/pkgs/by-name/oa/oasdiff/package.nix
+++ b/pkgs/by-name/oa/oasdiff/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "oasdiff";
-  version = "1.43.0";
+  version = "1.46.0";
 
   __darwinAllowLocalNetworking = true;
   __structuredAttrs = true;
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "oasdiff";
     repo = "oasdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wyqwE/U7yhTd+E3wc7LAcOFVKB7nbRoETmcUasMEvOg=";
+    hash = "sha256-SN9aex9ZPA7c6asQjvMuprIGGWl0hRMjxsLd5yyuGg4=";
   };
 
-  vendorHash = "sha256-p+cX/UKgM7GkymBoWdyRcS4l9CPUygduRe7SQp2PuiA=";
+  vendorHash = "sha256-DdAuFG1hir3wkVuLCBVuYgkixB63WHfPqTOtnk7XyNI=";
 
   subPackages = [ "." ];
 
