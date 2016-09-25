From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fix maintainers
Date: Sun, 25 Sep 2016 19:30:33 +0000
Message-ID: <18958.patch.2a801600bede@nixpkgs.nixlore.dev>
In-Reply-To: <18958@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958/commits/2a801600bede24753867c67fc5d505e666650efa
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsbeautifier/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/jsbeautifier/default.nix b/pkgs/development/python-modules/jsbeautifier/default.nix
index b3b203e4ed09..166b9f1010ca 100644
--- a/pkgs/development/python-modules/jsbeautifier/default.nix
+++ b/pkgs/development/python-modules/jsbeautifier/default.nix
@@ -21,6 +21,5 @@ stdenv.mkDerivation rec {
     homepage    = "http://jsbeautifier.org";
     description = "JavaScript unobfuscator and beautifier.";
     license     = stdenv.lib.licenses.mit;
-        maintainers = with stdenv.lib.maintainers; [ iElectric thoughtpolice cwoac ];
   };
 }
