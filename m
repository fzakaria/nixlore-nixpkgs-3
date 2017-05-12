From: "Marc Nickert" <marcnnn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtiff 4.0.7-5 to 4.0.7-6
Date: Fri, 12 May 2017 16:09:31 +0000
Message-ID: <25742.patch.9f6746b217ad@nixpkgs.nixlore.dev>
In-Reply-To: <25742@nixpkgs.nixlore.dev>
References: <25742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25742/commits/9f6746b217ad54f5f5da24d4c5f4991352ed0899
X-GitHub-Login: marcnnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index c67057031490..a5f67da9d109 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   prePatch =let
       # https://lwn.net/Vulnerabilities/711777/
       debian = fetchurl {
-        url = http://http.debian.net/debian/pool/main/t/tiff/tiff_4.0.7-5.debian.tar.xz;
-        sha256 = "1ribxdn89wx3nllcyh7ql3dx6wpr1h7z3waglz1w7dklxm43q67l";
+        url = http://http.debian.net/debian/pool/main/t/tiff/tiff_4.0.7-6.debian.tar.xz;
+        sha256 = "9c9048c28205bdbeb5ba36c7a194d0cd604bd137c70961607bfc8a079be5fa31";
       };
     in ''
       tar xf '${debian}'
