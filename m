From: "Andrew Cann" <shum@canndrew.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] undaemonize: add version date
Date: Wed, 12 Jul 2017 10:42:48 +0000
Message-ID: <27325.patch.e6a966e24a67@nixpkgs.nixlore.dev>
In-Reply-To: <27325@nixpkgs.nixlore.dev>
References: <27325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27325/commits/e6a966e24a679b6f638be434f418dfb441250af0
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/undaemonize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/undaemonize/default.nix b/pkgs/tools/system/undaemonize/default.nix
index 6fdbf3c12130..292824753220 100644
--- a/pkgs/tools/system/undaemonize/default.nix
+++ b/pkgs/tools/system/undaemonize/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
-  name = "undaemonize";
+  name = "undaemonize-2017-07-11";
   src = fetchFromGitHub {
     repo = "undaemonize";
     owner = "nickstenning";
