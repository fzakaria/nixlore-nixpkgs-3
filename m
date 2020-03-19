From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Remove platforms from metadata
Date: Thu, 19 Mar 2020 08:12:05 +0000
Message-ID: <82926.patch.58536f080ccd@nixpkgs.nixlore.dev>
In-Reply-To: <82926@nixpkgs.nixlore.dev>
References: <82926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82926/commits/58536f080ccd0f0f9d7843f695ae09138ca0eb41
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdfposter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pdfposter/default.nix b/pkgs/development/python-modules/pdfposter/default.nix
index d7216ad77718..43e2f1f57f75 100644
--- a/pkgs/development/python-modules/pdfposter/default.nix
+++ b/pkgs/development/python-modules/pdfposter/default.nix
@@ -16,6 +16,5 @@ buildPythonPackage rec {
     homepage = "https://pdfposter.readthedocs.io";
     license = licenses.gpl3;
     maintainers = with maintainers; [ wamserma ];
-    platforms = platforms.all;
   };
 }
