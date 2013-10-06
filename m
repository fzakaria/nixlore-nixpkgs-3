From: =?utf-8?q?Matija_=C5=A0uklje?= <matija@suklje.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Fixed the sha line.
Date: Sun, 06 Oct 2013 22:13:03 +0000
Message-ID: <1051.patch.12470a04997b@nixpkgs.nixlore.dev>
In-Reply-To: <1051@nixpkgs.nixlore.dev>
References: <1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1051/commits/12470a04997b5254ed7bbf222343ca43d99736af
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/eventlist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/eventlist/default.nix b/pkgs/applications/office/eventlist/default.nix
index e8ab602fb56c..3a4f16403662 100644
--- a/pkgs/applications/office/eventlist/default.nix
+++ b/pkgs/applications/office/eventlist/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://kde-look.org/CONTENT/content-files/107779-plasmoid-eventlist-0.6.95.tar.bz2";
-    sha256 = "29d3ff0b84353c2e563e05f75cd729b9e2971365eed9b8ce9b38d94f51901b94"
+    sha256 = "29d3ff0b84353c2e563e05f75cd729b9e2971365eed9b8ce9b38d94f51901b94";
   };
 
   doCheck = true;
