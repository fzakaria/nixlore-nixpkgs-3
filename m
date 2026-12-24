From: "Benjamin" <notmeguy404@waifu.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add not3meguy
Date: Thu, 24 Dec 2026 16:27:17 +0000
Message-ID: <606971.patch.78a4a06243f5@nixpkgs.nixlore.dev>
In-Reply-To: <606971@nixpkgs.nixlore.dev>
References: <606971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606971/commits/78a4a06243f50029b078140e558592d87c4ca8c9
X-GitHub-Login: not3meguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 7 +++++++
 pkgs/by-name/si/simplescreenrecorder/package.nix | 8 ++++++--
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b190122c8cc..6984c0379043 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22242,6 +22242,13 @@
     github = "nosewings";
     githubId = 24929858;
   };
+  not3meguy = {
+    name = "Benjamin";
+    github = "not3meguy";
+    githubId = 351205219;
+    email = "notmeguy404@waifu.club";
+  };
+
   not-a-cowfr = {
     name = "Andrew Gielow";
     email = "agielow@proton.me";
diff --git a/pkgs/by-name/si/simplescreenrecorder/package.nix b/pkgs/by-name/si/simplescreenrecorder/package.nix
index 9cc2dce6c3e1..c8e48e0a61d4 100644
--- a/pkgs/by-name/si/simplescreenrecorder/package.nix
+++ b/pkgs/by-name/si/simplescreenrecorder/package.nix
@@ -73,11 +73,15 @@ stdenv.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater { };
 
-  meta = {
+    meta = {
     description = "Screen recorder for Linux";
-    homepage = "https://www.maartenbaert.be/simplescreenrecorder";
+    homepage = "https://maartenbaert.be/simplescreenrecorder";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
 }
+<<<<<<< Updated upstream
+=======
+
+>>>>>>> Stashed changes
