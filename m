From: "Nikolay Korotkiy" <sikmir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 4.8.0 -> 4.10.1
Date: Thu, 13 Feb 2020 17:10:40 +0000
Message-ID: <80033.patch.324cd4d076c1@nixpkgs.nixlore.dev>
In-Reply-To: <80033@nixpkgs.nixlore.dev>
References: <80033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80033/commits/324cd4d076c1ed77bcced93750738eaceaa77164
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index fc7575ea92ce..f3cb280c1b6a 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -30,11 +30,11 @@ let
 in
 mkDerivation rec {
   pname = "calibre";
-  version = "4.8.0";
+  version = "4.10.1";
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${version}/${pname}-${version}.tar.xz";
-    sha256 = "1lk44qh3hzqhpz2b00iik7cgjg4xm36qjh2pxflkjnbk691gbpqk";
+    sha256 = "10iisfdymds3d802gjn7ci9xqpa60yxk2xskhlkfq7p5q2bkqd3l";
   };
 
   patches = [
