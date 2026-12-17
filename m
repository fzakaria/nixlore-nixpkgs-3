From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xbitmaps: enable structuredAttrs
Date: Thu, 17 Dec 2026 18:10:22 +0000
Message-ID: <603870.patch.f7558209add1@nixpkgs.nixlore.dev>
In-Reply-To: <603870@nixpkgs.nixlore.dev>
References: <603870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603870/commits/f7558209add10e5db13875fab75392909f46b136
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbitmaps/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xb/xbitmaps/package.nix b/pkgs/by-name/xb/xbitmaps/package.nix
index 5d60e45dfdd9..142ec92cdd92 100644
--- a/pkgs/by-name/xb/xbitmaps/package.nix
+++ b/pkgs/by-name/xb/xbitmaps/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.freedesktop.org/xorg/data/bitmaps";
     description = "X BitMap (XBM) format bitmaps commonly used in X.Org applications";
