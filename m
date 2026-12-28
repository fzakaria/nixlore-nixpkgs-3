From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-tpc: 1.0.12 -> 1.0.13
Date: Mon, 28 Dec 2026 10:54:51 +0000
Message-ID: <608414.patch.35a0b4aee60c@nixpkgs.nixlore.dev>
In-Reply-To: <608414@nixpkgs.nixlore.dev>
References: <608414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608414/commits/35a0b4aee60cf4572a752fb328fe5c160f86d4c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-tpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-tpc/package.nix b/pkgs/by-name/go/go-tpc/package.nix
index d0ab9375d9ca..cb147020f59f 100644
--- a/pkgs/by-name/go/go-tpc/package.nix
+++ b/pkgs/by-name/go/go-tpc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-tpc";
-  version = "1.0.12";
+  version = "1.0.13";
 
   src = fetchFromGitHub {
     owner = "pingcap";
     repo = "go-tpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O+zHHSjucFh8T42P/IQAA993DmskJfoo1WdO8T95I88=";
+    hash = "sha256-ImakrFnknET2KWSRll5hqIHP2T4KM5XbFXDbdONro1I=";
   };
 
-  vendorHash = "sha256-JInXHnHW5jfKism5OscYSJJjBBB7URYLSVpo4EJ/HAs=";
+  vendorHash = "sha256-Uh8mEALz9VEkp5dRCJuhw2y02Plo4w9tTb3kgKc5OhY=";
 
   ldflags = [
     "-s"
