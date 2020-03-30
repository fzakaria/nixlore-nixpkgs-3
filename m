From: "bhougland18" <benjamin.hougland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/tools/misc/babashka/default.nix
Date: Mon, 30 Mar 2020 13:33:29 +0000
Message-ID: <83776.patch.feeca8533b49@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776/commits/feeca8533b49b2cfbe1a5b5573362425f5239b06
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Martin Milata <martin@martinmilata.cz>
---
 pkgs/tools/misc/babashka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
index 14b4b8be4fbe..b6aae0d2813a 100644
--- a/pkgs/tools/misc/babashka/default.nix
+++ b/pkgs/tools/misc/babashka/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchcurl, lib, graalvm8 }:
+{ stdenv, fetchurl, lib, graalvm8 }:
 
 stdenv.mkDerivation rec{
   pname = "babashka";
