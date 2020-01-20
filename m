From: "flyfloh" <webstuff@fly-soft.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/pymetno/default.nix
Date: Mon, 20 Jan 2020 20:27:56 +0000
Message-ID: <78132.patch.66983e080c22@nixpkgs.nixlore.dev>
In-Reply-To: <78132@nixpkgs.nixlore.dev>
References: <78132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78132/commits/66983e080c22618aa5297f499abf6e84f903b3fb
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/pymetno/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
index 83defe43c5f6..129ec21e05ce 100644
--- a/pkgs/development/python-modules/pymetno/default.nix
+++ b/pkgs/development/python-modules/pymetno/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
 
   meta = with stdenv.lib; {
     description = "A library to communicate with the met.no api";
-    homepage = https://github.com/Danielhiversen/pyMetno/;
+    homepage = "https://github.com/Danielhiversen/pyMetno/";
     license = licenses.mit;
     maintainers = with maintainers; [ flyfloh ];
   };
