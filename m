From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nedit: add Holiu618 to maintainer
Date: Fri, 01 Jan 2027 06:45:02 +0000
Message-ID: <610063.patch.2508fb1fb936@nixpkgs.nixlore.dev>
In-Reply-To: <610063@nixpkgs.nixlore.dev>
References: <610063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610063/commits/2508fb1fb936521ffc520146590b58052c2023ca
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nedit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nedit/package.nix b/pkgs/by-name/ne/nedit/package.nix
index 58b95b6904c7..5f6da6d7fc3b 100644
--- a/pkgs/by-name/ne/nedit/package.nix
+++ b/pkgs/by-name/ne/nedit/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/nedit";
     description = "Fast, compact Motif/X11 plain text editor";
     platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [ Holiu618 ];
     license = lib.licenses.gpl2;
   };
 })
