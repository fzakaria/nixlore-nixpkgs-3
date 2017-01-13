From: =?utf-8?b?QmlyZ2VyIEouIE5vcmTDuGx1bQ==?= <birgerjn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3blocks: specify supported platforms
Date: Fri, 13 Jan 2017 16:23:52 +0000
Message-ID: <21858.patch.32f991f0948c@nixpkgs.nixlore.dev>
In-Reply-To: <21858@nixpkgs.nixlore.dev>
References: <21858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21858/commits/32f991f0948c15df474addf977dc6a579a5efc4a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/blocks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/blocks.nix b/pkgs/applications/window-managers/i3/blocks.nix
index 496da4232a40..6040e7f8faea 100644
--- a/pkgs/applications/window-managers/i3/blocks.nix
+++ b/pkgs/applications/window-managers/i3/blocks.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/vivien/i3blocks;
     license = licenses.gpl3;
     maintainers = [ "MindTooth" ];
-    platforms = platforms.all;
+    platforms = freebsd ++ linux ++ netbsd;
   };
 }
