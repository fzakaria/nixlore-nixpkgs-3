From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirit: 0.20.0 -> 0.21.0
Date: Mon, 14 Dec 2026 20:49:15 +0000
Message-ID: <602481.patch.9efe5cb6b85f@nixpkgs.nixlore.dev>
In-Reply-To: <602481@nixpkgs.nixlore.dev>
References: <602481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602481/commits/9efe5cb6b85f82ceb11b698ac7e5b325fd45024e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirit/package.nix b/pkgs/by-name/sp/spirit/package.nix
index 91f9f0391bb8..47595b9ced2b 100644
--- a/pkgs/by-name/sp/spirit/package.nix
+++ b/pkgs/by-name/sp/spirit/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "spirit";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "spirit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qHspeLNDyFsUmYM9xyzLk85og7SgfxD14vJcZCGl+34=";
+    hash = "sha256-HqyOFWZUfsGDDPEArqb2rZhCIfwuBjhD6Go04xuz/e0=";
   };
 
-  vendorHash = "sha256-PgBr1skaAKoCSrt2pxEw3Ffv8GcxZUtsUih8N6kuk2E=";
+  vendorHash = "sha256-LQmTf6ifFdFIF5HX8ii53wTkW+z5pTML5Ert0UA2zeU=";
 
   subPackages = [ "cmd/spirit" ];
 
