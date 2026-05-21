From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] cns11643-kai: fix version date
Date: Thu, 21 May 2026 14:28:32 +0000
Message-ID: <522675.patch.721d8c12a381@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/721d8c12a381531a25fe7fda63311fc018a90199
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rypervenche/cns11643-fonts/commit/refs/tags/0-unstable-2025-01-13 was made at 2025-03-20
---
 pkgs/by-name/cn/cns11643-kai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cn/cns11643-kai/package.nix b/pkgs/by-name/cn/cns11643-kai/package.nix
index bc63e2314301..93007286e915 100644
--- a/pkgs/by-name/cn/cns11643-kai/package.nix
+++ b/pkgs/by-name/cn/cns11643-kai/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cns11643-kai";
-  version = "0-unstable-2025-01-13";
+  version = "0-unstable-2025-03-20";
 
   src = fetchFromGitHub {
     owner = "rypervenche";
