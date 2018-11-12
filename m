From: =?utf-8?q?J=C3=A9r=C3=A9mie_Lesage?= <jeremie.lesage@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update github repository to new ramboxapp account
Date: Mon, 12 Nov 2018 09:57:56 +0000
Message-ID: <50262.patch.cf693f71f511@nixpkgs.nixlore.dev>
In-Reply-To: <50262@nixpkgs.nixlore.dev>
References: <50262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50262/commits/cf693f71f511abea867098bac6045918234f1510
X-GitHub-Login: jeremie-lesage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox/bare.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
index acc6c6055d17..2b9ce70e0ca3 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/bare.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
   version = "0.6.2";
 
   src = fetchFromGitHub {
-    owner = "saenzramiro";
-    repo = "rambox";
+    owner = "ramboxapp";
+    repo = "community-edition";
     rev = version;
     sha256 = "150vf62cp739l9dgpnksgpkffabs2wi15q217m3nai34irhwzk8m";
   };
