From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] npth: 1.4 and onwards are now lgpl2+
Date: Mon, 22 Jan 2018 23:24:39 +0000
Message-ID: <34175.patch.de8e50ce3313@nixpkgs.nixlore.dev>
In-Reply-To: <34175@nixpkgs.nixlore.dev>
References: <34175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34175/commits/de8e50ce3313e6f7eead0ad3bddd0c2c27ebddfe
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.5 commit log:
http://git.gnupg.org/cgi-bin/gitweb.cgi?p=npth.git;a=log;h=77c094e606b3952c470ccfa21b546bb13e4de1db

containing this commit:
http://git.gnupg.org/cgi-bin/gitweb.cgi?p=npth.git;a=commit;h=be579df4865a7565a604d6d8431ac55bb777fd3b
---
 pkgs/development/libraries/npth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/npth/default.nix b/pkgs/development/libraries/npth/default.nix
index a600938cdbb2..ae4cbd4e7268 100644
--- a/pkgs/development/libraries/npth/default.nix
+++ b/pkgs/development/libraries/npth/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
       that this is a solid way to provide a co-routine based framework.
     '';
     homepage = http://www.gnupg.org;
-    license = licenses.lgpl3;
+    license = licenses.lgpl2Plus;
     platforms = platforms.all;
   };
 }
