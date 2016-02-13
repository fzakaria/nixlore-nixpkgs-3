From: "Nicole Angel" <nikki@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepass-keefox: 1.5.4 -> 1.6.0b1
Date: Sat, 13 Feb 2016 16:18:09 +0000
Message-ID: <12972.patch.8b3e9cef6916@nixpkgs.nixlore.dev>
In-Reply-To: <12972@nixpkgs.nixlore.dev>
References: <12972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12972/commits/8b3e9cef6916f86940ed3c2f85b64f7a87a7019a
X-GitHub-Login: anicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepass-plugins/keefox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/keepass-plugins/keefox/default.nix b/pkgs/applications/misc/keepass-plugins/keefox/default.nix
index e32f0b7ca012..d0539e3639c4 100644
--- a/pkgs/applications/misc/keepass-plugins/keefox/default.nix
+++ b/pkgs/applications/misc/keepass-plugins/keefox/default.nix
@@ -1,12 +1,12 @@
 { stdenv, buildEnv, fetchurl, mono, unzip }:
 
 let
-  version = "1.5.4";
+  version = "1.6.0b1";
   drv = stdenv.mkDerivation {
     name = "keefox-${version}";
     src = fetchurl {
       url    = "https://github.com/luckyrat/KeeFox/releases/download/v${version}/${version}.xpi";
-      sha256 = "c7c30770beb0ea32cbdee5311d03a9910fb7772695af3aa655e4ae64cd4d8335";
+      sha256 = "c640fbc266b867cae4bd1758d3bf6a411208e72730f3b5eee6bcb7b5115b65ba";
     };
 
     meta = {
