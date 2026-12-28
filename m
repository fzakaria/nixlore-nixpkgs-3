From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasper: 4.2.9 -> 4.3.0
Date: Mon, 28 Dec 2026 01:45:23 +0000
Message-ID: <608295.patch.4bdc65b11472@nixpkgs.nixlore.dev>
In-Reply-To: <608295@nixpkgs.nixlore.dev>
References: <608295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608295/commits/4bdc65b11472af297acdc4ebaf67feb1e326b769
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jasper/package.nix b/pkgs/by-name/ja/jasper/package.nix
index eafddf6b27f5..5636ce97b8c1 100644
--- a/pkgs/by-name/ja/jasper/package.nix
+++ b/pkgs/by-name/ja/jasper/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasper";
-  version = "4.2.9";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "jasper-software";
     repo = "jasper";
     rev = "version-${finalAttrs.version}";
-    hash = "sha256-Z3eg3xNGFpvzvDp9ldYwh0JnrqfoaZQ7jc58hcZo+Qo=";
+    hash = "sha256-vAGn125/J7IeqmtqEXl8Yc35dJ5fGipX+zYmZCWMEbA=";
   };
 
   outputs = [
