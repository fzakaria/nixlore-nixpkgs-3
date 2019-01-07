From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] atlassian-confluence: 6.12.0 -> 6.12.2
Date: Mon, 07 Jan 2019 20:57:09 +0000
Message-ID: <53598.patch.847bd6e2d43a@nixpkgs.nixlore.dev>
In-Reply-To: <53598@nixpkgs.nixlore.dev>
References: <53598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53598/commits/847bd6e2d43a1c8013798f3677888f6642f025b0
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/confluence.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index 181a3fd90305..bed9319c7c26 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   name = "atlassian-confluence-${version}";
-  version = "6.12.0";
+  version = "6.12.2";
 
   src = fetchurl {
     url = "https://www.atlassian.com/software/confluence/downloads/binary/${name}.tar.gz";
-    sha256 = "0ip3j6id0554ynrs1rcxck4cs8j2hgxkv1rha9xhqikm89bdml7h";
+    sha256 = "043ng5q1rawmajgvdjzgch8baack8rxsi3qyln79gb00cy3sv9y0";
   };
 
   phases = [ "unpackPhase" "buildPhase" "installPhase" ];
