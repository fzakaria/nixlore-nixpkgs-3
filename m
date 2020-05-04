From: "Ben" <benbals+accounts@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/compilers/squeak/default.nix
Date: Mon, 04 May 2020 08:36:25 +0000
Message-ID: <86741.patch.53b3cd86caaa@nixpkgs.nixlore.dev>
In-Reply-To: <86741@nixpkgs.nixlore.dev>
References: <86741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86741/commits/53b3cd86caaaa5d255441bfd24c4472972ecdd37
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/squeak/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 10b28aa16575..c394f4e478a7 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner="OpenSmalltalk";
     repo="opensmalltalk-vm";
     rev="${version}";
-    sha256 = "0qxnmw5q836m09y7pkii1dwkjsjwa86pyhwxj11hxsf815r15c0v";
+    sha256 = "1cs0vmza1nq03i5f6w3j6l78j76qwlmc2aakvc10ivmy4vknglmc";
   };
 
   buildInputs = [
