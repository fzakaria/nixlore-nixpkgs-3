From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] snet: fix version
Date: Fri, 18 Dec 2026 23:03:16 +0000
Message-ID: <604439.patch.bf0e7c2c94fd@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/bf0e7c2c94fdf411c4884fdf0b201060ba36795d
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snet/package.nix b/pkgs/by-name/sn/snet/package.nix
index 6b58ee56338b..fb8b641a0346 100644
--- a/pkgs/by-name/sn/snet/package.nix
+++ b/pkgs/by-name/sn/snet/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "snet";
-  version = "unstable-2021-11-26";
+  version = "0.12.0-unstable-2021-11-26";
 
   src = fetchFromGitHub {
     owner = "monsterxx03";
