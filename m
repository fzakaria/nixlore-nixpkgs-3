From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gsb: mark as broken
Date: Sat, 26 Mar 2016 12:24:24 +0000
Message-ID: <14216.patch.1379baca94f3@nixpkgs.nixlore.dev>
In-Reply-To: <14216@nixpkgs.nixlore.dev>
References: <14216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14216/commits/1379baca94f3a14231811705ee7fb309571bad2b
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No active maintenance for several years; dependencies cannot be met.
---
 pkgs/games/gsb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/gsb/default.nix b/pkgs/games/gsb/default.nix
index 4c1a385baaf9..1c8f0334bf19 100644
--- a/pkgs/games/gsb/default.nix
+++ b/pkgs/games/gsb/default.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ jcumming ];
     platforms = [ "x86_64-linux" "i686-linux" ] ;
+    broken = true;
   };
 
 }
