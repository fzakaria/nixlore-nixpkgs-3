From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xcode: fix hash
Date: Mon, 31 Mar 2014 23:48:04 +0000
Message-ID: <2087.patch.4eefc983a2d4@nixpkgs.nixlore.dev>
In-Reply-To: <2087@nixpkgs.nixlore.dev>
References: <2087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2087/commits/4eefc983a2d4e2d7ac2bbe7cf8bc393fa8da3aaa
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index b80682b7550f..73585d59c0b3 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -11,7 +11,7 @@ in stdenv.mkDerivation rec {
   src = requireFile {
     name = "xcode_${version}.dmg";
     url = meta.homepage;
-    sha256 = "0zkggbmsfc5w53j1ncbpayvnn1vzpyzyjjjzhawq1jjfq465bfvh";
+    sha256 = "70bb550cc14eca80b9825f4ae9bfbf7f076bb75777311be428bc30a7eb7a6f7e";
   };
 
   phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];
