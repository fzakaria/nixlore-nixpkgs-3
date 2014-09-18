From: "Longrin Wischnewski" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepnote: add myself as a maintainer
Date: Thu, 18 Sep 2014 06:26:34 +0000
Message-ID: <4137.patch.23db66e79278@nixpkgs.nixlore.dev>
In-Reply-To: <4137@nixpkgs.nixlore.dev>
References: <4137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4137/commits/23db66e792787eaf0ef525a8b977c57186ee1fde
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/keepnote/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/keepnote/default.nix b/pkgs/applications/office/keepnote/default.nix
index 409da36b2640..8c3cabef9549 100644
--- a/pkgs/applications/office/keepnote/default.nix
+++ b/pkgs/applications/office/keepnote/default.nix
@@ -18,5 +18,6 @@ buildPythonPackage {
     description = "Note taking application";
     homepage = http://rasm.ods.org/keepnote;
     license = stdenv.lib.licenses.gpl2Plus;
+    maintainers = [ maintainers.robberer ];
   };
 }
