From: "eri451" <eri@c3d2.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] use release instead of release candidate
Date: Sat, 20 Apr 2019 19:54:56 +0000
Message-ID: <59931.patch.97fa1f9296bf@nixpkgs.nixlore.dev>
In-Reply-To: <59931@nixpkgs.nixlore.dev>
References: <59931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59931/commits/97fa1f9296bf6babf79ac64417b4c452f31d737b
X-GitHub-Login: eri451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/profanity/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 445a30326798..f880f212b4ce 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -20,7 +20,7 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "profanity-${version}";
-  version = "0.6.0.rc1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "boothj5";
