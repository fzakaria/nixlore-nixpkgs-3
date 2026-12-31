From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amiberry: 8.6.0 -> 8.6.1
Date: Thu, 31 Dec 2026 06:10:49 +0000
Message-ID: <609716.patch.bdb4a64448ed@nixpkgs.nixlore.dev>
In-Reply-To: <609716@nixpkgs.nixlore.dev>
References: <609716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609716/commits/bdb4a64448ed9e5bec9dcdebd0bf0245681315de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiberry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index b042058073f0..021610ae7805 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amiberry";
-  version = "8.6.0";
+  version = "8.6.1";
 
   src = fetchFromGitHub {
     owner = "BlitterStudio";
     repo = "amiberry";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ebprWHk21ixBtZYPpb9jQJyzNTUDjeNXCBxE1zwkwbU=";
+    hash = "sha256-hVxgmmpZnPXqMdx029k8z/cuigvmDBauTeH7rRlMVvw=";
   };
 
   nativeBuildInputs = [
