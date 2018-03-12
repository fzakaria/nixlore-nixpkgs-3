From: "Adam Washington" <adam.washington@stfc.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Fix typo in license for xhtml2pdf python package
Date: Mon, 12 Mar 2018 09:28:37 +0000
Message-ID: <36852.patch.068d792fedbf@nixpkgs.nixlore.dev>
In-Reply-To: <36852@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852/commits/068d792fedbfb6f14b9f7bb52179a392e6886e52
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xhtml2pdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
index 2d1112fe02e4..51b00390dc27 100644
--- a/pkgs/development/python-modules/xhtml2pdf/default.nix
+++ b/pkgs/development/python-modules/xhtml2pdf/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   meta = {
     description = "A pdf converter for the ReportLab Toolkit";
     homepage = https://github.com/xhtml2pdf/xhtml2pdf;
-    license = lib.licenses.asl2;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rprospero ];
   };
 }
