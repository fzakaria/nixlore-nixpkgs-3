From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbox: 1.4.37 -> 1.4.38
Date: Sat, 02 Jan 2027 10:10:44 +0000
Message-ID: <610502.patch.2a8f31d70b83@nixpkgs.nixlore.dev>
In-Reply-To: <610502@nixpkgs.nixlore.dev>
References: <610502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610502/commits/2a8f31d70b83bc8bf157a45af5315a8b4ce8d454
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 120058a85617..46049b3f6558 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
-  version = "1.4.37";
+  version = "1.4.38";
 
   src = fetchFromGitLab {
     owner = "BuildGrid";
     repo = "buildbox/buildbox";
     tag = finalAttrs.version;
-    hash = "sha256-5mTzcTycQz+YVRDphEMaeXTcv7qY/lseNUjgbHOYp9E=";
+    hash = "sha256-nBsCRmU6CODzQenK8fRtBCoOjJRc+hpVaiD5RWazcbc=";
   };
 
   nativeBuildInputs = [
