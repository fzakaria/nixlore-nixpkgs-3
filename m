From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] adcskiller: fix version date
Date: Thu, 21 May 2026 14:28:08 +0000
Message-ID: <522675.patch.4ad52579548e@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/4ad52579548e977bf97d940be94f1df01ef24fbd
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grimlockx/ADCSKiller/commit/d74bfea91f24a09df74262998d60f213609b45c6 was made at 2023-05-19
---
 pkgs/by-name/ad/adcskiller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
index f7fc354e5cb5..6bafb6fb761d 100644
--- a/pkgs/by-name/ad/adcskiller/package.nix
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "adcskiller";
-  version = "0-unstable-2024-05-19";
+  version = "0-unstable-2023-05-19";
   pyproject = false;
 
   src = fetchFromGitHub {
