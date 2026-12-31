From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swpui: 0.11.0 -> 0.12.0
Date: Thu, 31 Dec 2026 21:31:47 +0000
Message-ID: <609964.patch.fa7c669c44cf@nixpkgs.nixlore.dev>
In-Reply-To: <609964@nixpkgs.nixlore.dev>
References: <609964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609964/commits/fa7c669c44cf9899f7ab3a23655fb8b4d0dabe5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swpui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swpui/package.nix b/pkgs/by-name/sw/swpui/package.nix
index b60c8b22e545..5e8eba04b0cc 100644
--- a/pkgs/by-name/sw/swpui/package.nix
+++ b/pkgs/by-name/sw/swpui/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swpui";
-  version = "0.11.0";
+  version = "0.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "swpui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/o2q9jb4BPmYUHxWKMFWeTj7SHBvgQt5vepysIdkid4=";
+    hash = "sha256-wJtJnyBHHT2ec1HeIslE+hk3EYcqLqbwqC7vFBVjpbA=";
   };
 
-  cargoHash = "sha256-v75fC811FiAG7HMSeNifvk/Pj67fptcEeMwstNAcf3c=";
+  cargoHash = "sha256-P88wyoOI3Z1nhlfljZuFhtEqTzkq31B2mvtqcm5RK54=";
 
   meta = {
     description = "TUI utility to search and replace with a focus on ergonomics, speed and case-awareness";
