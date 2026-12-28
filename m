From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripdrag: 0.4.13 -> 0.4.14
Date: Mon, 28 Dec 2026 13:58:29 +0000
Message-ID: <608498.patch.40c94555afe5@nixpkgs.nixlore.dev>
In-Reply-To: <608498@nixpkgs.nixlore.dev>
References: <608498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608498/commits/40c94555afe5b173d34875f7e013d35442ef8ebc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripdrag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/ripdrag/package.nix b/pkgs/by-name/ri/ripdrag/package.nix
index 84f1330183cb..489fa1fd86e9 100644
--- a/pkgs/by-name/ri/ripdrag/package.nix
+++ b/pkgs/by-name/ri/ripdrag/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ripdrag";
-  version = "0.4.13";
+  version = "0.4.14";
 
   src = fetchFromGitHub {
     owner = "nik012003";
     repo = "ripdrag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zpfT/nMy+sndDg3RWjbJ3ZxyBWoCst+cA+GKUBCTd1g=";
+    hash = "sha256-I3vDXp1zKZiazbCMEUnWwvYEq2B1wm+VgcyMpVcalOY=";
   };
 
-  cargoHash = "sha256-JitYn3SDCG/1UG2FZyGbhvXqTUJ/g977IBK84pgDcNw=";
+  cargoHash = "sha256-qoGeDaSO9EtTgjT0vqbBX5mPJjDGryin/3HnkBUYvbI=";
 
   nativeBuildInputs = [
     pkg-config
