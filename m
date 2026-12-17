From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslh: 2.3.1 -> 2.3.2
Date: Thu, 17 Dec 2026 01:03:32 +0000
Message-ID: <603469.patch.6be3957eaf48@nixpkgs.nixlore.dev>
In-Reply-To: <603469@nixpkgs.nixlore.dev>
References: <603469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603469/commits/6be3957eaf480be993238a81983589ebe28990a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sslh/package.nix b/pkgs/by-name/ss/sslh/package.nix
index e377d4c5f83d..358f31e28262 100644
--- a/pkgs/by-name/ss/sslh/package.nix
+++ b/pkgs/by-name/ss/sslh/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sslh";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "yrutschle";
     repo = "sslh";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wHolBYn9pmCYEA6FkYkE1PJtlH0MZJkSVz+tSj3cS60=";
+    hash = "sha256-PdzXQbk8Ia6avouiMllzmr3uz11AUOgU0kIDXKGIY8k=";
   };
 
   postPatch = "patchShebangs *.sh";
