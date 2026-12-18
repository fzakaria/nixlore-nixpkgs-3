From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] mpvScripts: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:22 +0000
Message-ID: <604439.patch.0b70a84df467@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/0b70a84df467d460fe4f9de9e2fc909377b16cb3
X-GitHub-Login: Merded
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
