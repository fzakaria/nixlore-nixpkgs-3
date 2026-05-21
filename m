From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] ia-writer-duospace: fix version date
Date: Thu, 21 May 2026 14:28:49 +0000
Message-ID: <522675.patch.55764a39f767@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/55764a39f767ed0e425af400e583eb2e9f4d81b0
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iaolo/iA-Fonts/commit/55edf60f544078ab1e14987bc67e9029a200e0eb was made at 2018-06-12
---
 pkgs/by-name/ia/ia-writer-duospace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ia/ia-writer-duospace/package.nix b/pkgs/by-name/ia/ia-writer-duospace/package.nix
index aea39c017bd5..83d42ae41872 100644
--- a/pkgs/by-name/ia/ia-writer-duospace/package.nix
+++ b/pkgs/by-name/ia/ia-writer-duospace/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ia-writer-duospace";
-  version = "0-unstable-2018-07-21";
+  version = "0-unstable-2018-06-12";
 
   src = fetchFromGitHub {
     owner = "iaolo";
