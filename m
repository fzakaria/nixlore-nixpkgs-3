From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] dkimproxy: set ekleog as maintainer
Date: Sat, 27 May 2017 09:17:35 +0000
Message-ID: <26147.patch.e47c238f8fd3@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147/commits/e47c238f8fd3c9c9facf8de41093869bc723d45d
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                     | 1 +
 pkgs/servers/mail/dkimproxy/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e31a193a77b8..a67eef843fca 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -160,6 +160,7 @@
   ehegnes = "Eric Hegnes <eric.hegnes@gmail.com>";
   ehmry = "Emery Hemingway <emery@vfemail.net>";
   eikek = "Eike Kettner <eike.kettner@posteo.de>";
+  ekleog = "Leo Gaspard <leo@gaspard.io>";
   elasticdog = "Aaron Bull Schaefer <aaron@elasticdog.com>";
   eleanor = "Dejan Lukan <dejan@proteansec.com>";
   elitak = "Eric Litak <elitak@gmail.com>";
diff --git a/pkgs/servers/mail/dkimproxy/default.nix b/pkgs/servers/mail/dkimproxy/default.nix
index a0c77e011eb5..b65d338d0398 100644
--- a/pkgs/servers/mail/dkimproxy/default.nix
+++ b/pkgs/servers/mail/dkimproxy/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     description = "SMTP-proxy that signs and/or verifies emails";
     homepage = http://dkimproxy.sourceforge.net/;
     license = licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ maintainers.ekleog ];
     platforms = platforms.all;
   };
 }
