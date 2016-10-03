From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python-ropper: add homepage and license
Date: Mon, 03 Oct 2016 16:54:43 +0000
Message-ID: <19199.patch.a47085d3dfe5@nixpkgs.nixlore.dev>
In-Reply-To: <19199@nixpkgs.nixlore.dev>
References: <19199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19199/commits/a47085d3dfe50ae6f51a6f20f966c5ea1e40fd59
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dcf31fe9898..2ba366dd909d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21873,8 +21873,8 @@ in modules // {
     };
     propagatedBuildInputs = with self; [ capstone filebytes readline ];
     meta = with pkgs.stdenv.lib; {
-      homepage = "";
-      license = "";
+      homepage = "https://scoding.de/ropper/";
+      license = licenses.gpl2;
       description = "Show information about files in different file formats";
       maintainers = with maintainers; [ bennofs ];
     };
