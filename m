From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Remove dashes from version
Date: Mon, 08 Jan 2018 22:26:34 +0000
Message-ID: <33630.patch.c4a6afb9462f@nixpkgs.nixlore.dev>
In-Reply-To: <33630@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630/commits/c4a6afb9462f014ca278635cc9665fe76d4f066e
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/librepcb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index be491a81ebe3..d436559d14c1 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "librepcb-${version}";
-  version = "2017-12-29";
+  version = "20171229";
 
   src = fetchFromGitHub {
     owner = "LibrePCB";
