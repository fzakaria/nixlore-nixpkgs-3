From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] berglas: 2.0.19 -> 2.0.22
Date: Fri, 01 Jan 2027 15:20:12 +0000
Message-ID: <610188.patch.409351ff23b5@nixpkgs.nixlore.dev>
In-Reply-To: <610188@nixpkgs.nixlore.dev>
References: <610188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610188/commits/409351ff23b56b4184f2898961757946bcef1d20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
