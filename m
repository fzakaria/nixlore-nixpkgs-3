From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] undaemonize: fix version date
Date: Thu, 21 May 2026 14:28:19 +0000
Message-ID: <522675.patch.d2c5b7ab0c8c@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/d2c5b7ab0c8cfaa0a4f1cbda5edf50128a7ffa7c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nickstenning/undaemonize/commit/a181cfd900851543ee1f85fe8f76bc8916b446d4 was made at 2017-02-09
---
 pkgs/by-name/un/undaemonize/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/undaemonize/package.nix b/pkgs/by-name/un/undaemonize/package.nix
index e76711719fa2..2d1649180e15 100644
--- a/pkgs/by-name/un/undaemonize/package.nix
+++ b/pkgs/by-name/un/undaemonize/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "undaemonize";
-  version = "0-unstable-2017-07-11";
+  version = "0-unstable-2017-02-09";
 
   src = fetchFromGitHub {
     repo = "undaemonize";
