From: "Jean-Philippe Braun" <eon@patapon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] nextcloud: 13.0.0 -> 13.0.1
Date: Thu, 07 Dec 2017 16:41:55 +0000
Message-ID: <32416.patch.fc403a8d7e88@nixpkgs.nixlore.dev>
In-Reply-To: <32416@nixpkgs.nixlore.dev>
References: <32416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32416/commits/fc403a8d7e88de55f5133ed23aafd3944461a55c
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae3782b2fb43e57bc0209a818779e1b867d31257)

fixes #38550
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 2e423246c515..e6baf9e64d8b 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name= "nextcloud-${version}";
-  version = "13.0.0";
+  version = "13.0.1";
 
   src = fetchurl {
     url = "https://download.nextcloud.com/server/releases/${name}.tar.bz2";
-    sha256 = "38e6064432a2d1a044f219028d3fd46cb7a943a47e11eef346810bd289705aec";
+    sha256 = "048x3x6d11m75ghxjcjzm8amjm6ljirv6djbl53awwp9f5532hsp";
   };
 
   installPhase = ''
