From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-nestopia: 0-unstable-2026-11-02 -> 0-unstable-2026-12-27
Date: Wed, 30 Dec 2026 13:54:23 +0000
Message-ID: <609439.patch.9014ec430594@nixpkgs.nixlore.dev>
In-Reply-To: <609439@nixpkgs.nixlore.dev>
References: <609439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609439/commits/9014ec430594da0695efa1f058b19b82c7d35b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-nestopia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-nestopia/package.nix b/pkgs/by-name/hi/highscore-nestopia/package.nix
index 436a554ed4a1..41a0947692f2 100644
--- a/pkgs/by-name/hi/highscore-nestopia/package.nix
+++ b/pkgs/by-name/hi/highscore-nestopia/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-nestopia";
-  version = "0-unstable-2026-11-02";
+  version = "0-unstable-2026-12-27";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "nestopia";
-    rev = "261623ec5f085eba20ce233d8f3dac91a43ae87b";
-    hash = "sha256-wUe2NXZuGuBi34ckpTKmnp06Q0grQQ4rlzRaHf/eP+A=";
+    rev = "f0aa4a2fa48d5dfcca0b030395a82e8ba55c428b";
+    hash = "sha256-tlKTtycP83qSFaxZBTDQp4m1t/vv1JaXmOqNRYqGV9U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
