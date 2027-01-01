From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename Plarpoon to plarpoon
Date: Fri, 01 Jan 2027 01:01:22 +0000
Message-ID: <610009.patch.adf8b948f989@nixpkgs.nixlore.dev>
In-Reply-To: <610009@nixpkgs.nixlore.dev>
References: <610009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610009/commits/adf8b948f9895f4cdb7ce1950618553bc8d2807a
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 4 ++--
 pkgs/by-name/ps/ps3-disc-dumper/package.nix  | 2 +-
 pkgs/by-name/tu/tutanota-desktop/package.nix | 2 +-
 pkgs/by-name/wo/wowup-cf/package.nix         | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 901b88b88b53..cd3a0d6cbe3d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24138,9 +24138,9 @@
     github = "plamper";
     githubId = 59016721;
   };
-  Plarpoon = {
+  plarpoon = {
     name = "Alessandro Suha";
-    github = "Plarpoon";
+    github = "plarpoon";
     githubId = 40299833;
   };
   PlasmaPower = {
diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index 640c696f00a8..dc5a729257a0 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -86,7 +86,7 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       evanjs
       gepbird
-      Plarpoon
+      plarpoon
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "ps3-disc-dumper";
diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index b4094331702a..e16a2efd2f52 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -37,7 +37,7 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       s0ssh
-      Plarpoon
+      plarpoon
     ];
     mainProgram = "tutanota-desktop";
     platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index 74c35de6b9b7..e1ff5a24d316 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -37,7 +37,7 @@ appimageTools.wrapType2 {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       pbek
-      Plarpoon
+      plarpoon
     ];
     platforms = [ "x86_64-linux" ];
   };
