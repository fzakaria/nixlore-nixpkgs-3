From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove meta attributes
Date: Sun, 21 Jan 2018 12:25:39 +0000
Message-ID: <34098.patch.97d3b04deed9@nixpkgs.nixlore.dev>
In-Reply-To: <34098@nixpkgs.nixlore.dev>
References: <34098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34098/commits/97d3b04deed9ff2a537226f67382f55a39892a88
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gpp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/gpp/default.nix b/pkgs/development/tools/gpp/default.nix
index 46a008d74727..461110b63d71 100644
--- a/pkgs/development/tools/gpp/default.nix
+++ b/pkgs/development/tools/gpp/default.nix
@@ -22,7 +22,5 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl3;
     maintainers = with maintainers; [ nmattia ];
     platforms = with platforms; linux ++ darwin;
-    downloadPage = "https://github.com/logological/gpp";
-    inherit version;
   };
 }
