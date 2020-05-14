From: "Eduard Bopp" <eduard.bopp@aepsil0n.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alot: replace geistesk as maintainer
Date: Thu, 14 May 2020 09:37:48 +0000
Message-ID: <87803.patch.c56295432672@nixpkgs.nixlore.dev>
In-Reply-To: <87803@nixpkgs.nixlore.dev>
References: <87803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87803/commits/c5629543267254aa0f6489566256d89b4aaa6078
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested by geistesk here:
https://github.com/NixOS/nixpkgs/pull/87803#issuecomment-628711513
---
 pkgs/development/python-modules/alot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/alot/default.nix b/pkgs/development/python-modules/alot/default.nix
index 71ad0c85fcbd..a2012132024b 100644
--- a/pkgs/development/python-modules/alot/default.nix
+++ b/pkgs/development/python-modules/alot/default.nix
@@ -61,6 +61,6 @@ buildPythonPackage rec {
     description = "Terminal MUA using notmuch mail";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ geistesk ];
+    maintainers = with maintainers; [ aepsil0n ];
   };
 }
