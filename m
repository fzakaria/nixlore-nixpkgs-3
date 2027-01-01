From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] berglas: 2.0.19 -> 2.0.22
Date: Fri, 01 Jan 2027 21:45:24 +0000
Message-ID: <610312.patch.80ae02a058ff@nixpkgs.nixlore.dev>
In-Reply-To: <610312@nixpkgs.nixlore.dev>
References: <610312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610312/commits/80ae02a058ff25e8298f3204cf081365ec7b264a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GoogleCloudPlatform/berglas/releases/tag/v2.0.22

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/be/berglas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/berglas/package.nix b/pkgs/by-name/be/berglas/package.nix
index 571f1166aaec..dd40c9a73fec 100644
--- a/pkgs/by-name/be/berglas/package.nix
+++ b/pkgs/by-name/be/berglas/package.nix
@@ -35,16 +35,16 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "berglas";
-  version = "2.0.19";
+  version = "2.0.22";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "berglas";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-i8Wosl4SN5zZCx2YYCzhUASfnQrzGQgnmjRzdJf3aag=";
+    sha256 = "sha256-NqQoo9TFmrGZOmiGGoBAUXqs5OQhR33gdL8mbdR6j8U=";
   };
 
-  vendorHash = "sha256-+O9AUl4SeplUvxlIsZGxrIsscjEJWU9hR4FvekkzFS0=";
+  vendorHash = "sha256-RlIODFLyh3DsA+qTMlhcwMHgR6renBmxOnVEncK8p2U=";
 
   ldflags = [
     "-s"
