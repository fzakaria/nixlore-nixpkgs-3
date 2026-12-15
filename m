From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: 5.8.5 -> 5.11.0
Date: Tue, 15 Dec 2026 21:50:50 +0000
Message-ID: <602970.patch.52e45530d866@nixpkgs.nixlore.dev>
In-Reply-To: <602970@nixpkgs.nixlore.dev>
References: <602970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602970/commits/52e45530d8667b35d6b8f412f2ffc9af91fd58b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215215050.2gJB3XtHzL3vhFQo2CKVfXKvX7H9bJjDBrSK1Ndxm1c@z>

---
 pkgs/by-name/al/altus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index a3323cab38b8..58d3e119363a 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "altus";
-  version = "5.8.5";
+  version = "5.11.0";
   src = fetchurl {
     name = "altus-${finalAttrs.version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${finalAttrs.version}/Altus-${finalAttrs.version}.AppImage";
-    hash = "sha256-OwkFDNpoUvlgGIuf8qIZMjGBIgbJDCS7HZqPzcK83n8=";
+    hash = "sha256-DITaawm5zUYsv6wn1HYNvf8vJhe8Wf/uiG6z1VleDW0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
