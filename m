From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pdfding: relax qrcode dep
Date: Sat, 26 Dec 2026 15:27:47 +0000
Message-ID: <607676.patch.344abba711fd@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/344abba711fd857483e388380ecac3f3d8c7c771
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfding/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index bb0b13fd0582..60b27d2255cc 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -143,6 +143,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
     "psycopg2-binary"
     "pypdf"
     "pypdfium2"
+    "qrcode"
   ];
 
   checkInputs = with python.pkgs; [
