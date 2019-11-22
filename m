From: "tjilerom" <tjilerom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] remove broken=true from packages HaskellNet, HaskellNet-SSL, hsimport
Date: Fri, 22 Nov 2019 11:34:21 +0000
Message-ID: <73913.patch.367cbb4587e3@nixpkgs.nixlore.dev>
In-Reply-To: <73913@nixpkgs.nixlore.dev>
References: <73913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73913/commits/367cbb4587e33fe59399f0aca2a00e37a7fd968b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 00dbdb685d1b..223d0c8e99bb 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -9931,7 +9931,6 @@ self: {
        description = "Client support for POP3, SMTP, and IMAP";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};
 
   "HaskellNet-SSL" = callPackage
@@ -9949,7 +9948,6 @@ self: {
        description = "Helpers to connect to SSL/TLS mail servers with HaskellNet";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};
 
   "HaskellTorrent" = callPackage
@@ -126236,7 +126234,6 @@ self: {
        description = "Extend the import list of a Haskell source file";
        license = stdenv.lib.licenses.bsd3;
        hydraPlatforms = stdenv.lib.platforms.none;
-       broken = true;
      }) {};
 
   "hsini" = callPackage
