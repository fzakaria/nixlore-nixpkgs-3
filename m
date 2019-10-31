From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Update pkgs/development/compilers/sapmachine/default.nix
Date: Thu, 31 Oct 2019 20:29:31 +0000
Message-ID: <72385.patch.fd1cca42b14c@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/fd1cca42b14ca2ec0f4053cbdc44337ba725a555
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/development/compilers/sapmachine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index 83a0f91fae82..82d526b85200 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -51,5 +51,5 @@ in stdenv.mkDerivation rec {
     maintainers = with maintainers; [ choas ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
-};
+}
 in jdk
