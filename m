From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seamonkey: 2.53.24 -> 2.53.25
Date: Mon, 21 Dec 2026 13:19:25 +0000
Message-ID: <605530.patch.ea1c999f1170@nixpkgs.nixlore.dev>
In-Reply-To: <605530@nixpkgs.nixlore.dev>
References: <605530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605530/commits/ea1c999f117059bef9561cdaaee75b24b2a211f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seamonkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
index 0539cf5c05f6..212283fc4d8e 100644
--- a/pkgs/by-name/se/seamonkey/package.nix
+++ b/pkgs/by-name/se/seamonkey/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "seamonkey";
-  version = "2.53.24";
+  version = "2.53.25";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   # Upstream requires highly deprecated build tools to compile from source
   src = fetchurl {
     url = "https://archive.seamonkey-project.org/releases/${version}/linux-x86_64/en-US/seamonkey-${version}.en-US.linux-x86_64.tar.bz2";
-    sha256 = "sha256-Y/vh0PXKNbsijkfrWGqBxXh96/vCeiQhKeqeEzQp2Cw=";
+    sha256 = "sha256-5JkEZun4qZS6gi93sGOx0mwjh3oev5LhLcTePeT/DYA=";
   };
 
   nativeBuildInputs = [
