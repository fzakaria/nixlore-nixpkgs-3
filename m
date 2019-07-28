From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Improve style of arglist at top
Date: Sun, 28 Jul 2019 06:18:00 +0000
Message-ID: <65492.patch.c349ea8e1615@nixpkgs.nixlore.dev>
In-Reply-To: <65492@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492/commits/c349ea8e161505e450cf4195a510805b09cc08a0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/castget/default.nix        | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
index b4a57e9cad1f..2b5a455d8966 100644
--- a/pkgs/applications/networking/feedreaders/castget/default.nix
+++ b/pkgs/applications/networking/feedreaders/castget/default.nix
@@ -1,5 +1,12 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
-, glib, ronn, curl, id3lib, libxml2 }:
+{ lib, stdenv, fetchFromGitHub
+, autoreconfHook
+, pkgconfig
+, glib
+, ronn
+, curl
+, id3lib
+, libxml2
+}:
 
 stdenv.mkDerivation rec {
   pname = "castget";
