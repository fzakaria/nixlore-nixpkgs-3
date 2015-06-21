From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bastet: Add platforms
Date: Sun, 21 Jun 2015 20:02:31 +0000
Message-ID: <8449.patch.2caa1513542e@nixpkgs.nixlore.dev>
In-Reply-To: <8449@nixpkgs.nixlore.dev>
References: <8449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8449/commits/2caa1513542e0e404ffdc64c2d5dd90440289737
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had initially forgotten to add this.
---
 pkgs/games/bastet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/bastet/default.nix b/pkgs/games/bastet/default.nix
index a729a5b014f3..682756c77871 100644
--- a/pkgs/games/bastet/default.nix
+++ b/pkgs/games/bastet/default.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation rec {
     homepage = http://fph.altervista.org/prog/bastet.html;
     license = licenses.gpl3;
     maintainers = [ maintainers.dezgeg ];
+    platforms = platforms.linux;
   };
 }
