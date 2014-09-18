From: "lethalman" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "keepnote: add myself as a maintainer"
Date: Thu, 18 Sep 2014 08:44:07 +0000
Message-ID: <4139.patch.8f8f99bcc896@nixpkgs.nixlore.dev>
In-Reply-To: <4139@nixpkgs.nixlore.dev>
References: <4139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4139/commits/8f8f99bcc8966c4faf45ff1a77c756cdf136fb98
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/keepnote/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/keepnote/default.nix b/pkgs/applications/office/keepnote/default.nix
index 8c3cabef9549..409da36b2640 100644
--- a/pkgs/applications/office/keepnote/default.nix
+++ b/pkgs/applications/office/keepnote/default.nix
@@ -18,6 +18,5 @@ buildPythonPackage {
     description = "Note taking application";
     homepage = http://rasm.ods.org/keepnote;
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [ maintainers.robberer ];
   };
 }
