From: "Divam" <dfordivam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Mon, 21 Aug 2017 06:49:34 +0000
Message-ID: <28430.patch.58ee808614c0@nixpkgs.nixlore.dev>
In-Reply-To: <28430@nixpkgs.nixlore.dev>
References: <28430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28430/commits/58ee808614c09a859e469f77477f4072056ed5d7
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again adding the newline
---
 pkgs/development/libraries/openfst/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
index f389486d0f8b..690261438ab9 100644
--- a/pkgs/development/libraries/openfst/default.nix
+++ b/pkgs/development/libraries/openfst/default.nix
@@ -22,3 +22,4 @@ stdenv.mkDerivation rec {
     platforms = stdenv.lib.platforms.linux;
   };
 }
+
