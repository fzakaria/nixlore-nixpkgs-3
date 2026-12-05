From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tp-auto-kbbl: 0.1.5 -> 0.2.3
Date: Sat, 05 Dec 2026 23:37:01 +0000
Message-ID: <598135.patch.bf483777b7db@nixpkgs.nixlore.dev>
In-Reply-To: <598135@nixpkgs.nixlore.dev>
References: <598135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598135/commits/bf483777b7db45a9457e4e9b7d55bece42715d12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tp-auto-kbbl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tp-auto-kbbl/package.nix b/pkgs/by-name/tp/tp-auto-kbbl/package.nix
index de4211dfa861..dd4cfc990676 100644
--- a/pkgs/by-name/tp/tp-auto-kbbl/package.nix
+++ b/pkgs/by-name/tp/tp-auto-kbbl/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tp-auto-kbbl";
-  version = "0.1.5";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "saibotd";
     repo = "tp-auto-kbbl";
     rev = finalAttrs.version;
-    hash = "sha256-fhBCsOjaQH2tRsBjMGiDmZSIkAgEVxxywVp8/0uAaTU=";
+    hash = "sha256-HIFVgH5tPjuFxDES1ESYvXx0ug6uGe4OGxh2YwpAARE=";
   };
 
-  cargoHash = "sha256-Ptc4m+99YknHY28DR5WHt/JG9tgUOcbz/TezUkezmS8=";
+  cargoHash = "sha256-NBNQI5Ir6WFzfWYpgO0rs5U7cIU9cAmcF0DnPYPZdK8=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
