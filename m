From: "florianjacob" <accounts+github@florianjacob.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update os-release manpage link
Date: Sat, 07 Jan 2017 16:31:34 +0000
Message-ID: <21738.patch.acb7e409c645@nixpkgs.nixlore.dev>
In-Reply-To: <21738@nixpkgs.nixlore.dev>
References: <21738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21738/commits/acb7e409c64538c6314f32cebc1e1276c41de2e5
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the old manpage at 0pointer is still there, but does not seem to get updated
---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index ec423768296a..70cd3fb9766a 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -99,7 +99,7 @@ in
     };
 
     # Generate /etc/os-release.  See
-    # http://0pointer.de/public/systemd-man/os-release.html for the
+    # https://www.freedesktop.org/software/systemd/man/os-release.html for the
     # format.
     environment.etc."os-release".text =
       ''
