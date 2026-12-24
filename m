From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] potreeconverter: fix version
Date: Thu, 24 Dec 2026 22:41:48 +0000
Message-ID: <607073.patch.eded33586cc9@nixpkgs.nixlore.dev>
In-Reply-To: <607073@nixpkgs.nixlore.dev>
References: <607073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607073/commits/eded33586cc913ccdee0270357fd24bf447985ff
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/potreeconverter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/potreeconverter/package.nix b/pkgs/by-name/po/potreeconverter/package.nix
index 29249e15fc9f..44a11908cc69 100644
--- a/pkgs/by-name/po/potreeconverter/package.nix
+++ b/pkgs/by-name/po/potreeconverter/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "PotreeConverter";
-  version = "unstable-2023-02-27";
+  version = "2.1.1-unstable-2023-02-27";
 
   src = fetchFromGitHub {
     owner = "potree";
