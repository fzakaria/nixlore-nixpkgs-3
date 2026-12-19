From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchlog: 1.268.0 -> 1.270.0
Date: Sat, 19 Dec 2026 02:00:57 +0000
Message-ID: <604477.patch.c484ad76a16d@nixpkgs.nixlore.dev>
In-Reply-To: <604477@nixpkgs.nixlore.dev>
References: <604477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604477/commits/c484ad76a16d6b39462263f59cae349bb7796334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchlog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchlog/package.nix b/pkgs/by-name/wa/watchlog/package.nix
index af5d87a5fde0..6bb740cbe6ba 100644
--- a/pkgs/by-name/wa/watchlog/package.nix
+++ b/pkgs/by-name/wa/watchlog/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchlog";
-  version = "1.268.0";
+  version = "1.270.0";
 
   src = fetchFromGitLab {
     owner = "kevincox";
     repo = "watchlog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wiE1BzosSVl+PeHclZXSM8Zl57HBOJa9j5lyJaq6yP4=";
+    hash = "sha256-qw1hJfOqXO1kEn7cYlMKDiDq85xAbW/9t32BpzMbPGE=";
   };
 
-  cargoHash = "sha256-3U6d6I4Y6BXKOjC6nW4OOgCkp10+tpAeIIpYdEfgq8s=";
+  cargoHash = "sha256-JeUyC8GKzpRlBQ+mFWM8ddpkWJgfLNMcBwUfTmy4OtY=";
 
   meta = {
     description = "Easier monitoring of live logs";
