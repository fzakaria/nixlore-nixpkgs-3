From: "Benjamin Herr" <ben@0x539.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go_1_10: 1.10.3 -> 1.10.7
Date: Fri, 14 Dec 2018 13:43:48 +0000
Message-ID: <52049.patch.3cb3a24ce96c@nixpkgs.nixlore.dev>
In-Reply-To: <52049@nixpkgs.nixlore.dev>
References: <52049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52049/commits/3cb3a24ce96cf08106329954427d589dca6b3e00
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.10.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.10.nix b/pkgs/development/compilers/go/1.10.nix
index 832c020c40de..92a9291222f5 100644
--- a/pkgs/development/compilers/go/1.10.nix
+++ b/pkgs/development/compilers/go/1.10.nix
@@ -22,13 +22,13 @@ in
 
 stdenv.mkDerivation rec {
   name = "go-${version}";
-  version = "1.10.3";
+  version = "1.10.7";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "go";
     rev = "go${version}";
-    sha256 = "0i89298dgnmpmam3ifkm0ax266vvbq1yz7wfw8wwrcma0szrbrnb";
+    sha256 = "1alc7dagijdg4p4hhvlznlgcxsl8gz94v7p9wk3kn303y782dl41";
   };
 
   GOCACHE = "off";
