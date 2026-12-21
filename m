From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: 1.18.0 -> 1.18.1
Date: Mon, 21 Dec 2026 23:10:59 +0000
Message-ID: <605755.patch.a166479dc932@nixpkgs.nixlore.dev>
In-Reply-To: <605755@nixpkgs.nixlore.dev>
References: <605755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605755/commits/a166479dc932b8d54e2b4958bbe7d1f6e4e22c5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gopass/package.nix b/pkgs/by-name/go/gopass/package.nix
index a2db1b9f499a..e7ffa136ec09 100644
--- a/pkgs/by-name/go/gopass/package.nix
+++ b/pkgs/by-name/go/gopass/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass";
-  version = "1.18.0";
+  version = "1.18.1";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
     owner = "gopasspw";
     repo = "gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3UMelvk/jrGix/PV5T8B1KWIDZCjSEoDOdNomXuGas=";
+    hash = "sha256-1XILhDW0Ln9dj+4pfzLpJeXiqCNRIGcZF9H/XFmrntc=";
   };
 
   vendorHash = "sha256-15uf0GnSDuQffnh97DqyWWYmH0W+5lpscld9KkBFyes=";
