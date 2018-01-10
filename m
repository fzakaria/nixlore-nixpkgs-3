From: "Armin" <github@armin.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] graylog: 2.3.2 -> 2.4.0
Date: Wed, 10 Jan 2018 15:29:24 +0000
Message-ID: <33703.patch.5d6894c93399@nixpkgs.nixlore.dev>
In-Reply-To: <33703@nixpkgs.nixlore.dev>
References: <33703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33703/commits/5d6894c93399042a6c6ea959fba7678aa6bec89c
X-GitHub-Login: armin1402
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/graylog/default.nix b/pkgs/tools/misc/graylog/default.nix
index 11cbd87024f1..5c868ae5e2f6 100644
--- a/pkgs/tools/misc/graylog/default.nix
+++ b/pkgs/tools/misc/graylog/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  version = "2.3.2";
+  version = "2.4.0";
   name = "graylog-${version}";
 
   src = fetchurl {
     url = "https://packages.graylog2.org/releases/graylog/graylog-${version}.tgz";
-    sha256 = "0mzrhzbyblspia3qp85hvv5kdc7v3aird02q2pxrxbwca6wjlxcs";
+    sha256 = "12ipp1bji0ss0d20dpqx8d6x3p3h38qdfdy98qy37mjy0fi22vpq";
   };
 
   dontBuild = true;
