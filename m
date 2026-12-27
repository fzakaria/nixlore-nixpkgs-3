From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] mpvScripts: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:16 +0000
Message-ID: <607829.patch.0b1b93b4bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/0b1b93b4bd8d1764145380717d54acfcf7461a3d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/eisa01.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/eisa01.nix b/pkgs/by-name/mp/mpv/scripts/eisa01.nix
index 47721d5bf6c0..178d22e198a2 100644
--- a/pkgs/by-name/mp/mpv/scripts/eisa01.nix
+++ b/pkgs/by-name/mp/mpv/scripts/eisa01.nix
@@ -12,7 +12,7 @@ let
     let
       self = {
         inherit pname;
-        version = "25-09-2023-unstable-2025-06-21";
+        version = "0-unstable-2025-06-21";
 
         src = fetchFromGitHub {
           owner = "Eisa01";
