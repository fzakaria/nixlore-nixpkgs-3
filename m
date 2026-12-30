From: "Nikita Denissov" <n.denissov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viber: 27.3.0.2 -> 29.7.0.15
Date: Wed, 30 Dec 2026 16:46:40 +0000
Message-ID: <609495.patch.7e2457fae855@nixpkgs.nixlore.dev>
In-Reply-To: <609495@nixpkgs.nixlore.dev>
References: <609495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609495/commits/7e2457fae855da095dcce32766db843b1a5d76c2
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viber/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index bbac9131d3fa..3be00d351b87 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -38,6 +38,7 @@
   libmng,
   libopenmpt,
   libopus,
+  libpng,
   libpulseaudio,
   librsvg,
   libssh,
@@ -96,13 +97,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "viber";
-  version = "27.3.0.2";
+  version = "29.7.0.15";
 
   src = fetchurl {
     # Taking Internet Archive snapshot of a specific version to avoid breakage
     # on new versions
-    url = "https://web.archive.org/web/20260518041738/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
-    hash = "sha256-lhU03Ay5IABux66BCLDhugmkdu7x4TtLNwp5zVLdIPM=";
+    url = "https://web.archive.org/web/20261230164107/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
+    hash = "sha256-dAJMfxvsum8Ng4ZB65QomzzcToQLTLWDpvTsXpWCW8s=";
   };
 
   nativeBuildInputs = [
@@ -147,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     libmng
     libopenmpt
     libopus
+    libpng
     libpulseaudio
     librsvg
     libssh
