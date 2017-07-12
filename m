From: "Andrew Cann" <shum@canndrew.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] undaemonize: download specific commit rather than master
Date: Wed, 12 Jul 2017 10:42:47 +0000
Message-ID: <27325.patch.4f4be46f415c@nixpkgs.nixlore.dev>
In-Reply-To: <27325@nixpkgs.nixlore.dev>
References: <27325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27325/commits/4f4be46f415ceded672df5311ed97aa05192d357
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/undaemonize/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/undaemonize/default.nix b/pkgs/tools/system/undaemonize/default.nix
index 5aadc6258d95..6fdbf3c12130 100644
--- a/pkgs/tools/system/undaemonize/default.nix
+++ b/pkgs/tools/system/undaemonize/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     repo = "undaemonize";
     owner = "nickstenning";
-    rev = "master";
+    rev = "a181cfd900851543ee1f85fe8f76bc8916b446d4";
     sha256 = "1fkrgj3xfhj820qagh5p0rabl8z2hpad6yp984v92h9pgbfwxs33";
   };
   installPhase = ''
