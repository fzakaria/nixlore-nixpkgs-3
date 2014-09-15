From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix empty sha256's
Date: Mon, 15 Sep 2014 21:54:00 +0000
Message-ID: <4103.patch.25f2d88d795d@nixpkgs.nixlore.dev>
In-Reply-To: <4103@nixpkgs.nixlore.dev>
References: <4103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4103/commits/25f2d88d795df9c0434e5944e83e41a82b710f6f
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ngrok/deps.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ngrok/deps.nix b/pkgs/tools/misc/ngrok/deps.nix
index 9b2b5053fb7f..cc1ed2f3d486 100644
--- a/pkgs/tools/misc/ngrok/deps.nix
+++ b/pkgs/tools/misc/ngrok/deps.nix
@@ -8,7 +8,7 @@ let
       src = fetchhg {
         url = "https://bitbucket.org/kardianos/osext";
         rev = "10";
-        sha256 = "";
+        sha256 = "1sj9r5pm28l9sqx6354fwp032n53znx9k8495k3dfnyqjrkvlw6n";
       };
     }
     {
@@ -16,7 +16,7 @@ let
       src = fetchhg {
         url = "https://code.google.com/p/log4go";
         rev = "48";
-        sha256 = "";
+        sha256 = "0q906sxrmwir295virfibqvdzlaj340qh2r4ysx1ccjrjazc0q5p";
       };
     }
     {
