From: =?utf-8?q?Cillian_de_R=C3=B3iste?= <goibhniu@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] Fix the lexicographical ordering, lv2 comes before lxdvdrip (thanks shlevy)
Date: Tue, 03 Jul 2012 23:03:25 +0000
Message-ID: <35.patch.219bad5a69e5@nixpkgs.nixlore.dev>
In-Reply-To: <35@nixpkgs.nixlore.dev>
References: <35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35/commits/219bad5a69e5e3f1bcaffac59dd255279ce0e85c
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e40873d6dcd8..f3af40019392 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7032,10 +7032,10 @@ let
 
   lmms = callPackage ../applications/audio/lmms { };
 
-  lxdvdrip = callPackage ../applications/video/lxdvdrip { };
-
   lv2 = callPackage ../applications/audio/lv2 { };
 
+  lxdvdrip = callPackage ../applications/video/lxdvdrip { };
+
   lynx = callPackage ../applications/networking/browsers/lynx { };
 
   lyx = callPackage ../applications/misc/lyx {
