From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] glibmm: use GNOME GitLab homepage
Date: Tue, 29 Dec 2026 04:37:52 +0000
Message-ID: <608802.patch.3e44a23c48b8@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/3e44a23c48b8d0d7d3af6397778291652a224641
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/gl/glibmm_2_4/package.nix  | 2 +-
 pkgs/by-name/gl/glibmm_2_68/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
index 9801de790a8c..1f054782b5a6 100644
--- a/pkgs/by-name/gl/glibmm_2_4/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_4/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ interface to the GLib library";
 
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/glibmm";
 
     license = lib.licenses.lgpl2Plus;
 
diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
index 1b6cb629cdec..92f9678303b1 100644
--- a/pkgs/by-name/gl/glibmm_2_68/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "C++ interface to the GLib library";
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/glibmm";
     license = lib.licenses.lgpl2Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
