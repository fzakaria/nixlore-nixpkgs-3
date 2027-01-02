From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materia-theme-transparent: 0-unstable-2021-05-10 -> 20210322-unstable-2021-05-10
Date: Sat, 02 Jan 2027 07:52:59 +0000
Message-ID: <610477.patch.8b6130378c6f@nixpkgs.nixlore.dev>
In-Reply-To: <610477@nixpkgs.nixlore.dev>
References: <610477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610477/commits/8b6130378c6ff84bf7908629eac8c029e86d5036
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materia-theme-transparent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
index f8cebc2f6e18..18dc12124421 100644
--- a/pkgs/by-name/ma/materia-theme-transparent/package.nix
+++ b/pkgs/by-name/ma/materia-theme-transparent/package.nix
@@ -7,7 +7,7 @@
 }:
 materia-theme.overrideAttrs (old: {
   pname = "materia-theme-transparent";
-  version = "0-unstable-2021-05-10";
+  version = "20210322-unstable-2021-05-10";
 
   src = fetchFromGitHub {
     owner = "ckissane";
