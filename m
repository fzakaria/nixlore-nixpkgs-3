From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/audio/parlatype/default.nix
Date: Wed, 13 Mar 2019 17:24:47 +0000
Message-ID: <57593.patch.8513438f5ab0@nixpkgs.nixlore.dev>
In-Reply-To: <57593@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593/commits/8513438f5ab0db7ba2c8e81a1f96c1ee8c631aa9
X-GitHub-Login: melchips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the leading 'v' on the version attribute.

Co-Authored-By: melchips <melchips@users.noreply.github.com>
---
 pkgs/applications/audio/parlatype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
index 19de1275efc8..2a3ec274b0ef 100644
--- a/pkgs/applications/audio/parlatype/default.nix
+++ b/pkgs/applications/audio/parlatype/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "parlatype";
-  version = "v1.6-beta";
+  version = "1.6-beta";
 
   src = fetchFromGitHub {
     owner  = "gkarsay";
