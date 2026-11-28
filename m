From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: 2.9.0 -> 2.11-rc1
Date: Sat, 28 Nov 2026 19:05:06 +0000
Message-ID: <594672.patch.5d5a4be8d441@nixpkgs.nixlore.dev>
In-Reply-To: <594672@nixpkgs.nixlore.dev>
References: <594672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594672/commits/5d5a4be8d441914d882731ea041b1d86f90fc5de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
index 4b0d29ed563e..769bdd706f76 100644
--- a/pkgs/by-name/kb/kbd/package.nix
+++ b/pkgs/by-name/kb/kbd/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kbd" + lib.optionalString withVlock "-vlock";
-  version = "2.9.0";
+  version = "2.11-rc1";
 
   __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/legion/kbd.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uUECxFdm/UhoHKLHLFe6/ygCQ+4mrQOZExKl+ReaTNw=";
+    hash = "sha256-otE2BAHEwZlUktGTy8tRssFwHsFqAEBv2Y7j9Fm5Ojk=";
   };
 
   outputs = [
