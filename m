From: "David Asabina" <vid@bina.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ganttproject-bin: 2.8.9 -> 2.8.10
Date: Thu, 24 Jan 2019 11:46:43 +0000
Message-ID: <54536.patch.5c3c126b6514@nixpkgs.nixlore.dev>
In-Reply-To: <54536@nixpkgs.nixlore.dev>
References: <54536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54536/commits/5c3c126b65147234364437fca83b198ff0177ab6
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ganttproject-bin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/ganttproject-bin/default.nix b/pkgs/applications/misc/ganttproject-bin/default.nix
index 9e9d857d23b1..6bc18ba37904 100644
--- a/pkgs/applications/misc/ganttproject-bin/default.nix
+++ b/pkgs/applications/misc/ganttproject-bin/default.nix
@@ -4,10 +4,10 @@
 
 stdenv.mkDerivation rec {
   name = "ganttproject-bin-${version}";
-  version = "2.8.9";
+  version = "2.8.10";
 
-  src = let build = "r2335"; in fetchzip {
-    sha256 = "1fmfrsy9z2nff0bxwj7xsfbwkb9y1dmssvy5wkmf9ngihyzj3w1k";
+  src = let build = "r2364"; in fetchzip {
+    sha256 = "0cclgyqv4f9pjsdlh93cqvgbzrp8ajvrpc2xszs03sknqz2kdh7r";
     url = "https://dl.ganttproject.biz/ganttproject-${version}/"
         + "ganttproject-${version}-${build}.zip";
   };
