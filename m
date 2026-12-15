From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-online-accounts-gtk: 3.50.13 -> 3.50.14
Date: Tue, 15 Dec 2026 02:09:45 +0000
Message-ID: <602604.patch.2f0aa6230792@nixpkgs.nixlore.dev>
In-Reply-To: <602604@nixpkgs.nixlore.dev>
References: <602604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602604/commits/2f0aa6230792899ef29f5e17ff27ad5d966d8096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
index 182e3d188b1a..de2cc1d7ddf0 100644
--- a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-online-accounts-gtk";
-  version = "3.50.13";
+  version = "3.50.14";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "gnome-online-accounts-gtk";
     rev = finalAttrs.version;
-    hash = "sha256-Kiwe/3ST5hhC2guy3GOD0Zzuohb8j3DqUzS0124fmNo=";
+    hash = "sha256-oIOyh7KvPH6U3VyWp8BEf+GSuq2ldHa/ZIOnC9TelZM=";
   };
 
   nativeBuildInputs = [
