From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] tt-rss-plugin-ff-instagram: fix version date
Date: Thu, 21 May 2026 14:28:21 +0000
Message-ID: <522675.patch.b40e1fd74c95@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/b40e1fd74c9555f1eb7c07f57743d9cf5ef6915d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wltb/ff_instagram/commit/0366ffb18c4d490c8fbfba2f5f3367a5af23cfe8 was made at 2018-08-19
---
 pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
index f5808d117d2a..c42f358e0991 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "tt-rss-plugin-ff-instagram";
-  version = "0-unstable-2019-01-10"; # No release, see https://github.com/wltb/ff_instagram/issues/6
+  version = "0-unstable-2018-08-19"; # No release, see https://github.com/wltb/ff_instagram/issues/6
 
   src = fetchFromGitHub {
     owner = "wltb";
