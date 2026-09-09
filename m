From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fontc: enable __structuredAttrs
Date: Wed, 09 Sep 2026 07:56:17 +0000
Message-ID: <561525.patch.d1fbe87139d6@nixpkgs.nixlore.dev>
In-Reply-To: <561525@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525/commits/d1fbe87139d6e9ced41d1af3e14b9d605246e7ff
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 09392c591ec0..469513b72232 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -8,6 +8,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fontc";
   version = "2.0.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
