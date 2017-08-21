From: "Divam" <dfordivam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update default.nix
Date: Mon, 21 Aug 2017 06:49:33 +0000
Message-ID: <28430.patch.6b861f3bf838@nixpkgs.nixlore.dev>
In-Reply-To: <28430@nixpkgs.nixlore.dev>
References: <28430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28430/commits/6b861f3bf838e14427f0a732a35775eedefb8d1d
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openfst/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/openfst/default.nix b/pkgs/development/libraries/openfst/default.nix
index 690261438ab9..f389486d0f8b 100644
--- a/pkgs/development/libraries/openfst/default.nix
+++ b/pkgs/development/libraries/openfst/default.nix
@@ -22,4 +22,3 @@ stdenv.mkDerivation rec {
     platforms = stdenv.lib.platforms.linux;
   };
 }
-
