From: "Ian-Woo Kim" <ianwookim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cadaver: change to platform.unix and specify licence (gpl2)
Date: Wed, 30 Jul 2014 14:57:53 +0000
Message-ID: <3405.patch.676daf652991@nixpkgs.nixlore.dev>
In-Reply-To: <3405@nixpkgs.nixlore.dev>
References: <3405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3405/commits/676daf652991ae32c76f98653bf60d2b30d16de2
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cadaver/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/cadaver/default.nix b/pkgs/tools/networking/cadaver/default.nix
index 3fed3600b08a..83073df0a98f 100644
--- a/pkgs/tools/networking/cadaver/default.nix
+++ b/pkgs/tools/networking/cadaver/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
     description = "A command-line WebDAV client for Unix";
     homepage    = http://www.webdav.org/cadaver;
     maintainers = with maintainers; [ ianwookim ];
-    platforms   = platforms.all;
+    license     = licenses.gpl2;
+    platforms   = platforms.unix;
   };
 }
