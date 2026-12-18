From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umka-lang: 1.5.7 -> 2.0
Date: Fri, 18 Dec 2026 18:58:49 +0000
Message-ID: <604350.patch.46ff7b3c2225@nixpkgs.nixlore.dev>
In-Reply-To: <604350@nixpkgs.nixlore.dev>
References: <604350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604350/commits/46ff7b3c2225252885db67dc6344ef1d58da6acc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umka-lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umka-lang/package.nix b/pkgs/by-name/um/umka-lang/package.nix
index 852f7cc4d445..d79fc668def1 100644
--- a/pkgs/by-name/um/umka-lang/package.nix
+++ b/pkgs/by-name/um/umka-lang/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "umka-lang";
-  version = "1.5.7";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "vtereshkov";
     repo = "umka-lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ahM38oz1a1HhyNblolXYvg0adAkk5ttBwuA/De4NCPY=";
+    hash = "sha256-jiXx5TR3MO6lStVEv3ReIaLSZhxLQQ+pxUDlovv/qxc=";
   };
 
   postPatch = ''
