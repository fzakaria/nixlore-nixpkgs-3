From: "Luke Clifton" <Luke.Clifton@cba.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dvtm: refactor
Date: Fri, 21 Sep 2018 08:03:47 +0000
Message-ID: <47103.patch.32b467bf6a54@nixpkgs.nixlore.dev>
In-Reply-To: <47103@nixpkgs.nixlore.dev>
References: <47103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47103/commits/32b467bf6a5456c3f5251b60a305b7a1ad209693
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add platforms list.
---
 pkgs/tools/misc/dvtm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/dvtm/default.nix b/pkgs/tools/misc/dvtm/default.nix
index 91605a3c5502..58c602113ddb 100644
--- a/pkgs/tools/misc/dvtm/default.nix
+++ b/pkgs/tools/misc/dvtm/default.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.brain-dump.org/projects/dvtm;
     license = licenses.mit;
     maintainers = [ maintainers.vrthra ];
+    platforms = platforms.unix;
   };
 }
