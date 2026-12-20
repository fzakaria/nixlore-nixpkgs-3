From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tail-tray: 0.2.36 -> 0.2.38
Date: Sun, 20 Dec 2026 02:58:57 +0000
Message-ID: <604920.patch.2b988cb1b476@nixpkgs.nixlore.dev>
In-Reply-To: <604920@nixpkgs.nixlore.dev>
References: <604920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604920/commits/2b988cb1b476b8920bb136cb3c48344fe074b577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tail-tray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 3b2a8e7940ea..da785af836d8 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tail-tray";
-  version = "0.2.36";
+  version = "0.2.38";
 
   src = fetchFromGitHub {
     owner = "SneWs";
     repo = "tail-tray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J6UpyhNT46Hi7lN9dPjr8UR2pJCdbMF3eFSplbk4oMk=";
+    hash = "sha256-F4HLj5p/z1POx2KXrhQqUTohkXd6L1Yl/PxEvNwHyuM=";
   };
 
   nativeBuildInputs = with kdePackages; [
