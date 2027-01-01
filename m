From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypseus-singe: 3.0.2 -> 3.0.3
Date: Fri, 01 Jan 2027 14:46:09 +0000
Message-ID: <610178.patch.f3c4aa20ef6e@nixpkgs.nixlore.dev>
In-Reply-To: <610178@nixpkgs.nixlore.dev>
References: <610178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610178/commits/f3c4aa20ef6e5ca1fe2b94827ddc742ede203003
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypseus-singe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hypseus-singe/package.nix b/pkgs/by-name/hy/hypseus-singe/package.nix
index 156bdeb3e08b..91ca8a3566bc 100644
--- a/pkgs/by-name/hy/hypseus-singe/package.nix
+++ b/pkgs/by-name/hy/hypseus-singe/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hypseus-singe";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "DirtBagXon";
     repo = "hypseus-singe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FSG7W/7E64+TpXMSeVtv5OdfcAiz1khH2wP5OyZNQVk=";
+    hash = "sha256-ryVTForkky2Ttr42rhB+R7OW1BsYO/3J8itvutM8KGg=";
   };
 
   patches = [ ./use-shared-mpeg2.patch ];
