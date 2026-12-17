From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klassy: 6.7.3 -> 6.7.4
Date: Thu, 17 Dec 2026 21:44:27 +0000
Message-ID: <603953.patch.5bd342a56143@nixpkgs.nixlore.dev>
In-Reply-To: <603953@nixpkgs.nixlore.dev>
References: <603953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603953/commits/5bd342a561438f731319715a0d24d1854e50399c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klassy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
index 00f92f725f45..49aadea2552f 100644
--- a/pkgs/by-name/kl/klassy/package.nix
+++ b/pkgs/by-name/kl/klassy/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "klassy";
-  version = "6.7.3";
+  version = "6.7.4";
 
   src = fetchFromGitHub {
     owner = "paulmcauley";
     repo = "klassy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uk4uB1dzm4aA6pHeYTgvFBf5CVbAsxoWYJYGkCzxGfY=";
+    hash = "sha256-b9T/W8Fxf2iUsYm/G2l3Jo/kjIAj/xO5fS0uJ9REPVQ=";
   };
 
   nativeBuildInputs = [
