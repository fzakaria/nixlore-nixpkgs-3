From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Removing useless imports
Date: Sat, 06 Oct 2018 16:57:08 +0000
Message-ID: <47976.patch.37f8e8d8f3de@nixpkgs.nixlore.dev>
In-Reply-To: <47976@nixpkgs.nixlore.dev>
References: <47976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47976/commits/37f8e8d8f3de4d73e55927668822c54870059477
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 54c0cc7e75c7..9d62418443f5 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -4,7 +4,7 @@
 # This can be useful for deploying packages with NixOps, and to share
 # binary dependencies between projects.
 
-{ lib, stdenv, defaultCrateOverrides, fetchCrate, ncurses, rustc, binutils, gcc }:
+{ lib, stdenv, defaultCrateOverrides, fetchCrate, ncurses, rustc }:
 
 let
     # This doesn't appear to be officially documented anywhere yet.
