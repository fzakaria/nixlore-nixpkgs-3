From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playonlinux: mark as broken
Date: Fri, 12 Apr 2019 20:00:19 +0000
Message-ID: <59373.patch.ed4de742c7a8@nixpkgs.nixlore.dev>
In-Reply-To: <59373@nixpkgs.nixlore.dev>
References: <59373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59373/commits/ed4de742c7a8f02c03cd350e4a2a2d740440db1b
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build.
---
 pkgs/applications/misc/playonlinux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
index 3cb9bc8c9793..da029a535a0f 100644
--- a/pkgs/applications/misc/playonlinux/default.nix
+++ b/pkgs/applications/misc/playonlinux/default.nix
@@ -102,5 +102,6 @@ in stdenv.mkDerivation {
     license = licenses.gpl3;
     maintainers = [ maintainers.a1russell ];
     platforms = [ "x86_64-linux" "i686-linux" ];
+    broken = true;
   };
 }
