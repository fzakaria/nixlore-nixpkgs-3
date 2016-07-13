From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! wikicurses: init at 1.3
Date: Wed, 13 Jul 2016 11:49:26 +0000
Message-ID: <16916.patch.972e7598a901@nixpkgs.nixlore.dev>
In-Reply-To: <16916@nixpkgs.nixlore.dev>
References: <16916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16916/commits/972e7598a9011868466d9b87c99bc492fb15231c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wikicurses/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wikicurses/default.nix b/pkgs/applications/misc/wikicurses/default.nix
index 8ac602e186d2..a372adb2907e 100644
--- a/pkgs/applications/misc/wikicurses/default.nix
+++ b/pkgs/applications/misc/wikicurses/default.nix
@@ -9,7 +9,7 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "1yxgafk1sczg1xi2p6nhrvr3hchp7ydw98n48lp3qzwnryn1kxv8";
   };
 
-  propagatedBuildInputs = with pythonPackages; [ urwid beautifulsoup lxml ];
+  propagatedBuildInputs = with pythonPackages; [ urwid beautifulsoup4 lxml ];
 
   meta = {
     description = "A simple curses interface for MediaWiki sites such as Wikipedia";
