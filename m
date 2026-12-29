From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] libdlcr: remove dead homepage
Date: Tue, 29 Dec 2026 04:37:56 +0000
Message-ID: <608802.patch.c4c25613b1e6@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/c4c25613b1e6e6e747974e45ccff9bca9473d0d7
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/li/libdlcr/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libdlcr/package.nix b/pkgs/by-name/li/libdlcr/package.nix
index 549e16ffbc67..2f7caad7775b 100644
--- a/pkgs/by-name/li/libdlcr/package.nix
+++ b/pkgs/by-name/li/libdlcr/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Dragon Labs CR-8 Host Driver and Utilities";
-    homepage = "https://dragnlabs.com/";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ noderyos ];
