From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/applications/audio/parlatype/default.nix
Date: Wed, 13 Mar 2019 17:24:48 +0000
Message-ID: <57593.patch.f245241a84b2@nixpkgs.nixlore.dev>
In-Reply-To: <57593@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593/commits/f245241a84b2ab4c830d23599f1678f85c95ef13
X-GitHub-Login: melchips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using pname as github repository name.

Co-Authored-By: melchips <melchips@users.noreply.github.com>
---
 pkgs/applications/audio/parlatype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
index 2a3ec274b0ef..e10b8dab952d 100644
--- a/pkgs/applications/audio/parlatype/default.nix
+++ b/pkgs/applications/audio/parlatype/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner  = "gkarsay";
-    repo   = "parlatype";
+    repo   = pname;
     rev    = "98fffe19b7a0b9bdc893309321f435338a58423f";
     sha256 = "0bi0djic9kf178s7vl3y83v4rzhvynlvyf64n94fy80n2f100dj9";
   };
