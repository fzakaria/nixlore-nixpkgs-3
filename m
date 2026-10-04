From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/88] pngtools: 1.3 -> 1.4
Date: Sun, 04 Oct 2026 18:44:23 +0000
Message-ID: <570239.patch.25a90ae4c504@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/25a90ae4c504e81670d0c961aaa3955f94f4f433
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngtools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pn/pngtools/package.nix b/pkgs/by-name/pn/pngtools/package.nix
index 82a809baa5a8..15f2e5c1de63 100644
--- a/pkgs/by-name/pn/pngtools/package.nix
+++ b/pkgs/by-name/pn/pngtools/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pngtools";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "mikalstill";
     repo = "pngtools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2V4er/33z3rII8HdnVgaggG0aZjWlFgsRuBWzhvL8cE=";
+    hash = "sha256-RhaDoVXq9k4yuDi0XmdgLTLLmnvrebe2Xgck3yeIaJc=";
   };
 
   # we have docbook dtd 4.5 packaged, but not 4.4. 4.5 seems to work good enough.
