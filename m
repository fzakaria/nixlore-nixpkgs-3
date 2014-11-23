From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gramps: add license
Date: Sun, 23 Nov 2014 03:28:18 +0000
Message-ID: <5090.patch.fd259de158ef@nixpkgs.nixlore.dev>
In-Reply-To: <5090@nixpkgs.nixlore.dev>
References: <5090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5090/commits/fd259de158efc61f56b463f28bad82b6f68bf1f7
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gramps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index 4e6aac0afb0e..31cdb8d17863 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -52,5 +52,6 @@ pythonPackages.buildPythonPackage rec {
   meta = with stdenv.lib; {
     description = "Genealogy software";
     homepage = http://gramps-project.org;
+    license = licenses.gpl2;
   };
 }
