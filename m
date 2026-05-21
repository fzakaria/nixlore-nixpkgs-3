From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] dracula-qt5-theme: fix version date
Date: Thu, 21 May 2026 14:28:37 +0000
Message-ID: <522675.patch.c0b25d1e3115@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/c0b25d1e31158aa003c70c76f395141d4ad71305
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dracula/qt5/commit/7b25ee305365f6e62efb2c7aca3b4635622b778c was made at 2022-03-21
---
 pkgs/by-name/dr/dracula-qt5-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dracula-qt5-theme/package.nix b/pkgs/by-name/dr/dracula-qt5-theme/package.nix
index f520d1b4e2c0..e31aee8c7053 100644
--- a/pkgs/by-name/dr/dracula-qt5-theme/package.nix
+++ b/pkgs/by-name/dr/dracula-qt5-theme/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "dracula-theme";
-  version = "0-unstable-2022-05-21";
+  version = "0-unstable-2022-03-21";
 
   src = fetchFromGitHub {
     owner = "dracula";
