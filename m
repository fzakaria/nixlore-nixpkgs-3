From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-tour: fix version
Date: Wed, 23 Dec 2026 21:47:10 +0000
Message-ID: <606658.patch.0224aa4b4af6@nixpkgs.nixlore.dev>
In-Reply-To: <606658@nixpkgs.nixlore.dev>
References: <606658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606658/commits/0224aa4b4af618a889d4bdf934e9292ab4ac7685
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-tour/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-tour/package.nix b/pkgs/by-name/ni/nix-tour/package.nix
index 3368dac1a2dc..a1aae3ab4dc8 100644
--- a/pkgs/by-name/ni/nix-tour/package.nix
+++ b/pkgs/by-name/ni/nix-tour/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation rec {
   pname = "nix-tour";
-  version = "unstable-2022-01-03";
+  version = "0.0.1-unstable-2022-01-03";
 
   src = fetchFromGitHub {
     owner = "nixcloud";
